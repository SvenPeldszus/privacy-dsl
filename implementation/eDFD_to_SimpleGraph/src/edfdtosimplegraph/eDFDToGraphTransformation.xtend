package edfdtosimplegraph

import graph.AssetLabel
import graph.Edge
import graph.EdgeLabel
import graph.GraphAsset
import graph.GraphFactory
import graph.GraphPackage
import graph.Identifiable
import graph.Node
import graph.NodeResponsibility
import graph.SecurityLabel
import graph.Subgraphs
import java.util.Collections
import org.eclipse.emf.common.util.EList
import org.eclipse.emf.ecore.resource.Resource
import org.eclipse.viatra.query.runtime.api.ViatraQueryEngine
import org.eclipse.viatra.transformation.runtime.emf.modelmanipulation.IModelManipulations
import org.eclipse.viatra.transformation.runtime.emf.modelmanipulation.SimpleModelManipulations
import org.eclipse.viatra.transformation.runtime.emf.rules.batch.BatchTransformationRuleFactory
import org.eclipse.viatra.transformation.runtime.emf.transformation.batch.BatchTransformation
import org.eclipse.viatra.transformation.runtime.emf.transformation.batch.BatchTransformationStatements
import org.secdfd.model.Asset
import org.secdfd.model.AttackerProfile
import org.secdfd.model.ClassificationFixedContract
import org.secdfd.model.ClassificationVariableContract
import org.secdfd.model.ClusteringContract
import org.secdfd.model.ContractBase
import org.secdfd.model.ContractType
import org.secdfd.model.Element
import org.secdfd.model.Flow
import org.secdfd.model.Level
import org.secdfd.model.NamedEntity
import org.secdfd.model.Objective
import org.secdfd.model.SecurityContract
import org.secdfd.model.TransformationContract
import org.secdfd.model.Value
import traceability.EDFDToGraph
import traceability.TraceabilityPackage
import java.util.List
import org.eclipse.emf.common.util.Diagnostic
import org.eclipse.emf.ecore.util.Diagnostician

class eDFDToGraphTransformation {
	/** VIATRA Query Pattern group **/
	val extension EDFDXformM2M edfdxformm2m = EDFDXformM2M.instance

	/** EMF metamodels **/
	val extension TraceabilityPackage trPackage = TraceabilityPackage.eINSTANCE
	val extension GraphPackage graphPackage = GraphPackage.eINSTANCE

	/* Transformation-related extensions */
	extension BatchTransformation transformation
	extension BatchTransformationStatements statements

	/* Transformation rule-related extensions */
	extension BatchTransformationRuleFactory = new BatchTransformationRuleFactory
	extension IModelManipulations manipulation

	protected ViatraQueryEngine engine
	protected Resource resource
	var EDFDToGraph edfd2graph

	new(EDFDToGraph edfd2graph, ViatraQueryEngine engine) {
		this.edfd2graph = edfd2graph
		resource = edfd2graph.graphs.eResource
		this.engine = engine
		prepare(engine)
		createTransformation
	}

	private def createTransformation() {
		// Create VIATRA model manipulations
		this.manipulation = new SimpleModelManipulations(engine)
		// Create VIATRA Batch transformation
		transformation = BatchTransformation.forEngine(engine).build
		// Initialize batch transformation statements
		statements = transformation.transformationStatements
	}

	/*
	 * user defined transformation rules
	 */
	val buildFirstSubgraphRule = createRule.precondition(edfdtosimplegraph.EDFD.Matcher.querySpecification).action [
		val eDFD = it.edfd

		val graph = edfd2graph.graphs.createChild(graph_Subgraphs, subgraphs) => [
			// set all graph nodes later once they are transformed
			// set all graph assets later
		]

		edfd2graph.createChild(EDFDToGraph_EdfdGraphTraces, EDFDGraphTrace) => [
			addTo(EDFDGraphTrace_EdfdElements, eDFD)
			addTo(EDFDGraphTrace_GraphElements, graph)
		]

	].build

	val eDFDNodeElementRule = createRule.precondition(NodeElements.Matcher.querySpecification).action [
		val eDFDElement = it.el
		val eDFDElementName = eDFDElement.name
		val eDFD = eDFDElement.eContainer

		println('''Mapping eDFD Node element with Graph Nodes: «eDFDElementName»''')

		// find subgraph in target model
		val subgraph = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, eDFD as NamedEntity).filter(
			Subgraphs).head

		val graphNode = subgraph.createChild(subgraphs_Nodes, node) => [
			set(node_Name, eDFDElementName)
			// set default attacker observation to -1 -> has not been set
			set(node_AttackerObservation, -1)
		// set if the node is malicious
		// set(node_Attacker, eDFDElement.attacker)
		]

		edfd2graph.createChild(EDFDToGraph_EdfdGraphTraces, EDFDGraphTrace) => [
			addTo(EDFDGraphTrace_EdfdElements, eDFDElement)
			addTo(EDFDGraphTrace_GraphElements, graphNode)
		]
	].build

	val eDFDNodeAttackerZoneRule = createRule.precondition(Boundaries.Matcher.querySpecification).action [
		val eDFDBoundary = it.tb
		val eDFDBoundaryTrustFactor = eDFDBoundary.trustFactor

		// find subgraph in target model
		val subgraph = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, it.edfd as NamedEntity).filter(
			Subgraphs).head

		for (Element el : eDFDBoundary.elements) {
			// find this node in target graph
			var locate_correct_graph_node = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null,
				el as NamedEntity).filter(Node).head
			for (Node n : subgraph.nodes) {
				if (n.name == locate_correct_graph_node.name) {
					locate_correct_graph_node = n
				}
			}
			val correct_graph_node = locate_correct_graph_node

			// set that it can be malicious
			correct_graph_node.attacker = true

			// set trust factor from TrustZone if specified - convert enum to string
			if (eDFDBoundaryTrustFactor !== null) {
				correct_graph_node.trustFactor = eDFDBoundaryTrustFactor.literal
			}
		}

	].build

	val eDFDOutFlowRule = createRule.precondition(NodeElements.Matcher.querySpecification).action [
		val eDFDElement = it.el
		val eDFDElementName = eDFDElement.name
		val eDFDOutgoingFlows = eDFDElement.outflows // list of flows
		println('''Adding outgoing flows to node: «eDFDElementName»''')

		// find subgraph in target model (the only one)
		val subgraph = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, null).filter(Subgraphs).head

		var locate_correct_graph_node = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null,
			eDFDElement as NamedEntity).filter(Node).head
		for (Node n : subgraph.nodes) {
			if (n.name == locate_correct_graph_node.name) {
				locate_correct_graph_node = n
			}
		}
		val correct_graph_node = locate_correct_graph_node

		// create outgoing flows and link them to the nodes
		for (Flow fl : eDFDOutgoingFlows) {
			val targets = newArrayList()
			for (Element target : fl.target) {
				val t = target as NamedEntity
				targets.add(engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, t).filter(Node).head)
			}

			// find assets in target model
			val graphassets = newArrayList()
			for (Asset edfdasset : fl.assets) {
				graphassets.add(
					engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, edfdasset as NamedEntity).filter(
						GraphAsset).head)
			}

			// create new child of that node
			val graphEdge = correct_graph_node.createChild(node_Outedges, edge) as Identifiable => [
				// set the source as this node
				set(edge_Source, correct_graph_node)
				// set the target as the list of found references to other nodes
				addTo(edge_Target, targets)
				// add reference to all the assets
				addTo(edge_Graphassets, graphassets)
			]
			// concat the asset name to differentiate between subgraph elements
			graphEdge.ID = fl.name
			// set the number of flow
			graphEdge.number = fl.number
			edfd2graph.createChild(EDFDToGraph_EdfdGraphTraces, EDFDGraphTrace) => [
				addTo(EDFDGraphTrace_EdfdElements, fl)
				addTo(EDFDGraphTrace_GraphElements, graphEdge)
			]
		}

	].build

	val eDFDInFlowRule = createRule.precondition(NodeElements.Matcher.querySpecification).action [
		if (it.el.inflows.size > 0) {
			val eDFDElement = it.el
			val eDFDElementName = eDFDElement.name
			val eDFDIncomingFlows = eDFDElement.inflows // list of references
			println('''Adding ref to incoming edges to node: «eDFDElementName»''')

			// find subgraph in target model (the only one)
			val subgraph = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, null).filter(Subgraphs).head

			var locate_correct_graph_node = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null,
				eDFDElement as NamedEntity).filter(Node).head
			for (Node n : subgraph.nodes) {
				if (n.name == locate_correct_graph_node.name) {
					locate_correct_graph_node = n
				}
			}
			val correct_graph_node = locate_correct_graph_node

			for (Flow fl : eDFDIncomingFlows) {
				// find existing edge
				val existingEdge = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, fl).filter(Edge).head

				// add it to the incoming edges 
				correct_graph_node.inedges.add(existingEdge)
			}
		}

	].build

	val eDFDAssetRule = createRule.precondition(Assets.Matcher.querySpecification).action [
		val eDFDAsset = it.a
		val eDFDAssetValues = eDFDAsset.value
		val eDFD = eDFDAsset.eContainer

		println('''Mapping eDFD Asset with GraphAsset: «eDFDAsset.name»''')

		// find subgraph in target model
		val subgraph = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, eDFD as NamedEntity).filter(
			Subgraphs).head

		val gA = subgraph.createChild(subgraphs_Assets, graphAsset) as GraphAsset

		/* overwrite with the priorities coming from the eDFD model */
		for (Value v : eDFDAssetValues) {
			if (v.objective !== null) {
				setOrUpdateAssetLabel(gA.assetlabel, v.objective.literal, lvl(v.level))
			}
		}
		gA.ID = eDFDAsset.name

		edfd2graph.createChild(EDFDToGraph_EdfdGraphTraces, EDFDGraphTrace) => [
			addTo(EDFDGraphTrace_EdfdElements, eDFDAsset)
			addTo(EDFDGraphTrace_GraphElements, gA)
		]

	].build

	val eDFDProcessResponsibilitiesRule = createRule.precondition(Responsibilities.Matcher.querySpecification).action [
		val ContractBase eDFDResponsibility = it.r as ContractBase
		val eDFDResponsibilityProcess = eDFDResponsibility.process as NamedEntity
		val eDFDIncomingAssets = eDFDResponsibility.incomeassets
		val eDFDOutgoingAssets = eDFDResponsibility.outcomeassets

		// Get contract types from ContractBase.task (for SecurityContract) or set automatically for ML-Contracts
		// Convert ContractType enum values to strings
		val eDFDResponsibilityActions = newArrayList()

		// For SecurityContract: use existing task values and convert to strings
		if (eDFDResponsibility instanceof SecurityContract) {
			eDFDResponsibilityActions.addAll(eDFDResponsibility.task.map[t|t.literal])
		} else if (eDFDResponsibility instanceof ClassificationFixedContract) {
			// Automatically set ContractType::Classification as string
			eDFDResponsibilityActions.add(ContractType.CLASSIFICATION_FIXED.literal)
		} else if (eDFDResponsibility instanceof ClusteringContract) {
			eDFDResponsibilityActions.add(ContractType.CLUSTERING.literal)
		} else if (eDFDResponsibility instanceof ClassificationVariableContract) {
			eDFDResponsibilityActions.add(ContractType.CLASSIFICATION_VARIABLE.literal)
		} else if (eDFDResponsibility instanceof TransformationContract) {
			eDFDResponsibilityActions.add(ContractType.TRANSFORMATION.literal)
		}

		println('''Mapping eDFD Responsibility with Graph NodeResponsibility: «eDFDResponsibilityProcess.name»''')

		// find target process node (in graph)
		val node_of_process = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null,
			eDFDResponsibilityProcess).filter(Node).head

		// find incoming assets (in graph)
		val incomingassets_of_process = newArrayList()
		for (Asset s : eDFDIncomingAssets) {
			val o = s as NamedEntity
			incomingassets_of_process.add(
				engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, o).filter(GraphAsset).head)
		}
		// find outgoing assets (in graph)
		val outgoingassets_of_process = newArrayList()
		for (Asset s : eDFDOutgoingAssets) {
			val o = s as NamedEntity
			outgoingassets_of_process.add(
				engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, o).filter(GraphAsset).head)
		}

		// create new child of that node (node contains responsibilities)
		val graphResponsibility = node_of_process.createChild(node_Responsibility,
			nodeResponsibility) as NodeResponsibility => [
			// set incoming assets
			addTo(nodeResponsibility_Incomingassets, incomingassets_of_process)
			// set outgoing assets
			addTo(nodeResponsibility_Outgoingassets, outgoingassets_of_process)
			// set contract types as strings
			if (!eDFDResponsibilityActions.empty) {
				it.contractTypes.clear()
				it.contractTypes.addAll(eDFDResponsibilityActions)
			}
		]
		// actionsString can be derived directly from eDFDResponsibilityActions
		val actionsString = eDFDResponsibilityActions.toString
		val sourceResource = eDFDResponsibility.eResource()
		if (sourceResource === null) {
		    throw new IllegalStateException("Cannot identify a responsibility without its source resource")
		}
		graphResponsibility.ID =
		    "responsibility:" + sourceResource.getURIFragment(eDFDResponsibility)

		edfd2graph.createChild(EDFDToGraph_EdfdGraphTraces, EDFDGraphTrace) => [
			addTo(EDFDGraphTrace_EdfdElements, eDFDResponsibility)
			addTo(EDFDGraphTrace_GraphElements, graphResponsibility)
		]

	].build

	val eDFDProcessRule = createRule.precondition(ProcessElements.Matcher.querySpecification).action [
		val eDFDProcess = it.p
		val eDFDProcessOutgoingFlows = eDFDProcess.outflows
		val eDFDProcessName = eDFDProcess.name
		val eDFDProcessResponsibilities = eDFDProcess.contract

		println('''Mapping Process properties with Graph Node: «eDFDProcessName»''')

		// find target process node (in graph)
		val node_of_process = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, eDFDProcess).filter(Node).
			head
		// find target outgoing edges (in graph)
		val outgoingflows = newArrayList()
		for (Flow f : eDFDProcessOutgoingFlows) {
			val o = f as NamedEntity
			outgoingflows.add(engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, o).filter(Edge).head)
		}

		// connect them in the graph
		node_of_process.outedges.addAll(outgoingflows)

		// find target process responsibilities (in graph)
		val responsibilities_of_process = newArrayList()
		for (ContractBase r : eDFDProcessResponsibilities) {
			val o = r as NamedEntity
			responsibilities_of_process.add(
				engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, o).filter(NodeResponsibility).head)
		}

		// set the responsibilities in the graph
		node_of_process.responsibility.addAll(responsibilities_of_process)

	].build

	val eDFDTBRule = createRule.precondition(BoundariesAssets.Matcher.querySpecification).action [
		/*
		 * attacker profile from eDFD to graph -> attacker profiles are related to trust zones/subzones which are related to a group of elements. 
		 * if the attacker profile has skill level: -1 (default; not set), 0 (she can neither read/modify info here), 1 (she can intercept/read info here), 2 (she can tamper with it), ...
		 * attacker observation in graph is an attribute of Node
		 */
		val eDFDTB = it.tb
		val eDFDAsset = it.a
		val eDFDElementsInBoundary = eDFDTB.elements
		val eDFDAttackerProfilesForBoundary = eDFDTB.attackerprofile

		println('''Setting attacker observations to Graph Node: «eDFDTB.name»''')

		// find asset in target model
		val asset = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, eDFDAsset as NamedEntity).filter(
			GraphAsset).head

		// find subgraph in target model
		val subgraph = asset.eContainer as Subgraphs

		for (Element e : eDFDElementsInBoundary) {
			var locate_correct_graph_node = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null,
				e as NamedEntity).filter(Node).head
			for (Node n : subgraph.nodes) {
				if (n.name == locate_correct_graph_node.name) {
					locate_correct_graph_node = n
				}
			}
			val correct_graph_node = locate_correct_graph_node

			for (AttackerProfile ap : eDFDAttackerProfilesForBoundary) {
				val attacker_observation_skill = ap.observation
				if (attacker_observation_skill > correct_graph_node.attackerObservation) {
					// the attacker is more powerful -> always take the max observation power
					correct_graph_node.attackerObservation = attacker_observation_skill
				}
			}

		}

	].build

	val eDFDModifyAsset = createRule.precondition(edfdtosimplegraph.EDFDAsset.Matcher.querySpecification).action [
		val eDFDAsset = it.a
		val eDFDAssetSource = eDFDAsset.source // reference to one element
		val eDFDAssetTargets = eDFDAsset.targets // list of references to elements
		println('''Setting asset source and targets : «eDFDAsset.name»''')

		// find asset in target model
		val asset = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, eDFDAsset as NamedEntity).filter(
			GraphAsset).head

		// find subgraph in target model
		val subgraph = asset.eContainer as Subgraphs

		// find and add the source graph node
		var locate_correct_graph_node = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null,
			eDFDAssetSource as NamedEntity).filter(Node).head
		for (Node n : subgraph.nodes) {
			if (n.name == locate_correct_graph_node.name) {
				locate_correct_graph_node = n
			}
		}
		asset.source = locate_correct_graph_node

		// find and add the target graph nodes
		for (Element e : eDFDAssetTargets) {
			locate_correct_graph_node = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null,
				e as NamedEntity).filter(Node).head
			for (Node n : subgraph.nodes) {
				if (n.name == locate_correct_graph_node.name) {
					locate_correct_graph_node = n
				}
			}
			asset.targets.add(locate_correct_graph_node)
		}
	].build

	val eDFDToOneGraphRule = createRule.precondition(edfdtosimplegraph.EDFD.Matcher.querySpecification).action [
		val eDFD = it.edfd
		val eDFDAllElements = eDFD.elements
		val eDFDAllAssets = eDFD.asset

		// find subgraph in target model
		val subgraph = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, eDFD as NamedEntity).filter(
			Subgraphs).head

		// find graph nodes in target model
		val graph_nodes = newArrayList()
		for (Element el : eDFDAllElements) {
			val t = el as NamedEntity
			graph_nodes.add(engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, t).filter(Node).head)
		}
		// find graph assets in target model
		val graph_assets = newArrayList()
		for (Asset a : eDFDAllAssets) {
			val t = a as NamedEntity
			graph_assets.add(engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, t).filter(GraphAsset).head)
		}

		subgraph.nodes.addAll(graph_nodes)
		subgraph.assets.addAll(graph_assets)

	].build

	// updated
	val initLabels = createRule.precondition(edfdtosimplegraph.EEandDSElement.Matcher.querySpecification).action [

		println('''Inferring labels for «it.el.name»''')

		val sub = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, null).filter(Subgraphs).head

		var gn = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, it.el as NamedEntity).filter(Node).head
		for (n : sub.nodes) {
			if(n.name == gn.name) gn = n
		}

		for (Edge e : gn.outedges) {
			e.visited = true
			for (o : Objective.values) {
				val oStr = o.literal
				val max = e.graphassets.map[levelOf(assetlabel, oStr)].max
				if (max !== null && max >= 0) { // Only set label if max exists and is >= 0
					setOrUpdateEdgeLabel(e.edgelabel, oStr, max)
				}
			}
			println('''  → edge «e.ID» labelled
	                   ${e.edgelabel.map[objective + '=' + level].join(', ')}''')
		}

	].build
	
	def String getAllEdgeLabels(List<Flow> flows) {
	    flows.map [ f |
	        val edge = engine.edfd2simplegraph
	            .getAllValuesOfgraphElements(null, null, f as NamedEntity)
	            .filter(Edge).head
	
	        edge.ID + ":" +
	        edge.edgelabel
	            .sortBy[objective]
	            .map[objective + "=" + level]
	            .join(",")
	    ].join("|")
	}

	/**
	 * Sets, updates, or removes a security label.
	 *
	 * @return true if the label collection was modified, false otherwise.
	 */
	def boolean setOrUpdateAssetLabelIfChanged(EList<AssetLabel> list, String objStr, int level) {
	    val l = list.findFirst[objective == objStr]
	
	    // -1 means that no label should exist
	    if (level < 0) {
	        if (l !== null) {
	            list.remove(l)
	            return true
	        }
	        return false
	    }
	    
	    // Create a label if it does not exist
	    if (l === null) {
	        val newLabel = GraphFactory.eINSTANCE.createAssetLabel
	        newLabel.objective = objStr
	        newLabel.level = level
	        list.add(newLabel)
	        return true
	    }
		
	    // Update only if the level actually changed
	    if (l.level != level) {
	        l.level = level
	        return true
	    }
	
	    // No modification was necessary
	    return false
	}
	
	def boolean applyForward(NodeResponsibility nr) {
		//Apply Forward contract (copy input privacy label to output assets)
		
		// Forward contract requires same number of incoming and outgoing assets
		if (nr.incomingassets.size != nr.outgoingassets.size) {
	            throw new IllegalArgumentException("Forward contract must have same number of outgoing and incoming assets")
	        }
	
	    var changed = false
	    //Iterate over all incoming and outgoing assets
	    for (var i = 0; i < nr.incomingassets.size; i++) {
			
	        val incomingAsset = nr.incomingassets.get(i)
	        // Find the corresponding outgoing asset
	        val outgoingAsset = nr.outgoingassets.get(i)
	        
            for (o : Objective.values) {
                val objective = o.literal
                val level = levelOf(incomingAsset.assetlabel, objective)
                // Calculate and update the output label, update changed boolean if neccessary
                if (level>=0){
                	changed = setOrUpdateAssetLabelIfChanged(outgoingAsset.assetlabel,objective,level) || changed
                }
	        }
	    }
	    return changed
	}
	
	def boolean applyJoin(NodeResponsibility nr){
		// Apply Join contract: propagates most restrictive label from all corresponding incoming assets to one corresponding outgoing asset

		// Join contract requires one outgoing asset
		if (nr.outgoingassets.size>1) {
	            throw new IllegalArgumentException("Join contract cannot have multiple outgoing assets")
	        }
	        
		val outgoingAsset = nr.outgoingassets.head
		var changed=false
		//Set maximum label for all objectives
		for (o : Objective.values){
			var objective = o.literal
			var pMax = getMax(nr.incomingassets,objective)
			if (pMax >= 0){
				changed = setOrUpdateAssetLabelIfChanged(outgoingAsset.assetlabel,objective,pMax) || changed
			}
		}
		return changed
	}
	
	def boolean applyDecrypt(NodeResponsibility nr){
		//Apply Decrypt contract: For some reason, the original implementation of the decrypt contract does exactly the same as forward, so I leave it like this for now.
		return applyForward(nr)
	}
	
	def boolean applyEncrypt(NodeResponsibility nr){
		//Apply Encrypt contract: Set all output labels to 0
		
		var changed=false
		//Iterate over all output privacy labels, all objectives
		for (var i = 0; i < nr.outgoingassets.size; i++) {        
	        val outgoingAsset = nr.outgoingassets.get(i)
			for (o : Objective.values) {
				val oStr = o.literal
				changed=setOrUpdateAssetLabelIfChanged(outgoingAsset.assetlabel, oStr, 0)
			}
		}
		return changed
	}
	
	def boolean applyClassificationFixed(NodeResponsibility nr) {
		// Apply ClassificationFixed Contract: Set output privacy level based on model parameter, with output >= L if input is >=M
		
		// ClassificationFixed contract requires exactly one outgoing asset
		if (nr.outgoingassets.size>1) {
	            throw new IllegalArgumentException("ClassificationFixed contract cannot have multiple outgoing assets")
	        }
	        
		val outgoingAsset = nr.outgoingassets.head
		val contract = findContract(nr)
		val contractClass = contract as ClassificationFixedContract
		//Contract type limited to privacy objective
		var objective="Privacy"
		var pMax = getMax(nr.incomingassets,objective)
		val pModel = if(contractClass !== null && contractClass.getPModel() !== null) contractClass.getPModel() else Level.L
		val pOut=if(lvl(pModel)==0 && pMax>=2)1 else lvl(pModel) //Set output label to L if pModel = N, but maximum input level >=M
		val changed = setOrUpdateAssetLabelIfChanged(outgoingAsset.assetlabel,objective,pOut)
		return changed
	}
	
	def boolean applyClassificationVariable(NodeResponsibility nr) {
		// Apply Classification Variable contract: Set output privacy label based on output catalog asset
		
		// ClassificationVariable contract requires exactly one outgoing asset
		if (nr.outgoingassets.size>1) {
	            throw new IllegalArgumentException("ClassificationVariable contract cannot have multiple outgoing assets")
	        }
		
		val outgoingAsset = nr.outgoingassets.head
		val contract = findContract(nr)
		val contractClass = contract as ClassificationVariableContract
		val pCat = getMaxLevel(contractClass.getCatalog()) // Use the maximum privacy label from the item catalog
		//Contract type limited to privacy objective
		var objective="Privacy"
		var pMax = getMax(nr.incomingassets,objective)
		val pOut = if(pCat==0 && pMax>=2)1 else pCat //Set output label to L if pCat = N, but maximum input level >=M
		val changed = setOrUpdateAssetLabelIfChanged(outgoingAsset.assetlabel,objective,pOut)
		return changed
	}
	
	def boolean applyTransformation(NodeResponsibility nr) {
		//Apply Transformation Contract (Same as join)
		return applyJoin(nr)
	}
	
	def boolean applyClustering(NodeResponsibility nr) {
		//Apply Clustering contract (Set output label = L if all input labels >= M, N otherwise
		
		// Clustering contract requires exactly one outgoing asset
		if (nr.outgoingassets.size>1) {
	            throw new IllegalArgumentException("Clustering contract cannot have multiple outgoing assets")
	        }
	        
		val outgoingAsset = nr.outgoingassets.head
		//Contract type limited to privacy objective
		val objective="Privacy"
		var pMax = getMax(nr.incomingassets,objective)
		val pOut = if(pMax>=2)1 else 0 //Set output label to L if maximum input level >=M, N otherwise
		val changed = setOrUpdateAssetLabelIfChanged(outgoingAsset.assetlabel,objective,pOut)
		return changed
	}
	
	def List<GraphAsset> processNode(Node node) {
		//Evaluate all responsibilities for this process (responsibility = contract + incoming assets + outgoing assets

	    val changedAssets = newLinkedHashSet
	    		
	    for (NodeResponsibility nr : node.responsibility) {
	        var changed=false
	        switch nr.contractTypes.head{
	        	case "Forward": 
	        		changed = applyForward(nr)
	        	case "Copier":
	        		changed=applyForward(nr)
	        	case "Joiner": 
	        		changed = applyJoin(nr)
	        	case "EncryptOrHash": 
	        		changed = applyEncrypt(nr)
	        	case "Decrypt": 
	        		changed = applyDecrypt(nr)
	        	case "ClassificationFixed": 
	        		changed = applyClassificationFixed(nr)
	        	case "ClassificationVariable": 
	        		changed = applyClassificationVariable(nr)
	        	case "Transformation": 
	        		changed = applyTransformation(nr)
	        	case "Clustering": 
	        		changed = applyClustering(nr)
	        	default:
	        		println('''Unidentified contract type: «nr.contractTypes.head»''')
	        }
	        // If this contract changed labels, its outgoing assets may affect downstream processes
	        if (changed) {
	            changedAssets.addAll(nr.outgoingassets)
	        }
	    }
	    return changedAssets.toList
	}
	
	def void assignEdgeLabels(Iterable<Edge> edges) {
		// Assign edge labels based on their assets (assuming propagation was executed and assets are labeled)
	    for (Edge edge : edges) {
	        for (o : Objective.values) {
	            val objective = o.literal
	            val maxLevel = getMax(edge.graphassets,objective)
	            if (maxLevel >= 0) {
	            	setOrUpdateEdgeLabel(edge.edgelabel,objective,maxLevel)
	            }
	            if (o.getName=="Privacy"){
	        		logEdge(edge)
	        	}
		    	
	        }
	    }
	}
	

	val propagateLabelsInOrder = createRule.precondition(edfdtosimplegraph.EDFD.Matcher.querySpecification).action [
		
		// Initialize worklist with graph nodes (limit to processes with contracts)
		val sub = engine.edfd2simplegraph.getAllValuesOfgraphElements(null, null, null).filter(Subgraphs).head
		val worklist = newLinkedHashSet
		worklist.addAll(sub.nodes.filter[!responsibility.empty])
			
		//Propagate asset labels until convergence
		println("Propagating asset labels")
		while (!worklist.empty){
			//Get node
			val node = worklist.head
			worklist.remove(node)
			
			//Evaluate all contracts for that node
			val changedAssets=processNode(node)
			// Find all processes that consume at least one changed asset and add these to worklist for reevaluation
		    val changedNodes = newLinkedHashSet
		    for (Node candidate : sub.nodes) {
		        if (candidate.responsibility.exists[nr |nr.incomingassets.exists[asset |changedAssets.contains(asset)]]) {
	        		changedNodes.add(candidate)
				}
			}
			worklist.addAll(changedNodes)
		}
		
		//Assign Edge labels
		val edges=newHashSet
		for (Node n : sub.nodes){
			for (Edge e : n.outedges){
				edges.add(e)
			}
		}
		println("Assigning edge labels")
		assignEdgeLabels(edges.toList)
	].build

	def execute() {

		println('''Executing transformation on entire eDFD: «edfd2graph.edfds.name»''')
		edfd2graph.graphs.subgraphs.clear
		edfd2graph.edfdGraphTraces.clear
		edfd2graph.graphEndToEndTrace.clear

		buildFirstSubgraphRule.fireAllCurrent
		// fire the rules for assets
		eDFDAssetRule.fireAllCurrent
		// fire the rules for nodes and edges
		eDFDNodeElementRule.fireAllCurrent
		eDFDNodeAttackerZoneRule.fireAllCurrent
		eDFDOutFlowRule.fireAllCurrent
		eDFDInFlowRule.fireAllCurrent

		// fire the rules for responsibilities
		eDFDProcessResponsibilitiesRule.fireAllCurrent
		// fire the rules for processes
		eDFDProcessRule.fireAllCurrent
		// attacker observation
		eDFDTBRule.fireAllCurrent

		// add asset source and targets (as in end-to-end)
		eDFDModifyAsset.fireAllCurrent

		// execute to create one graph
		eDFDToOneGraphRule.fireAllCurrent

		// initialize labels
		initLabels.fireAllCurrent
		// propagate on the entire graph
		propagateLabelsInOrder.fireAllCurrent
		
		val diagnostic = Diagnostician.INSTANCE.validate(edfd2graph.graphs)
		if (diagnostic.severity != Diagnostic.OK) {
		    println("Graph validation failed:")
		    printDiagnostic(diagnostic,"")
		}
		else{
			println("Graph validation successful:")
		}

	}
	
	private def String severityName(int severity) {
	    switch severity {
	        case Diagnostic.ERROR: "ERROR"
	        case Diagnostic.WARNING: "WARNING"
	        case Diagnostic.INFO: "INFO"
	        default: "UNKNOWN"
	    }
	}
	
	private def void printDiagnostic(Diagnostic diagnostic, String indent) {
	    if (diagnostic.severity != Diagnostic.OK) {
	        val node = diagnostic.data.filter(Node).head
	
	        if (node !== null && diagnostic.message.contains("PrivacyPolicyViolation")) {
	            printTrustViolation(node, indent)
	        } else {
	            println('''«indent»[«severityName(diagnostic.severity)»] «diagnostic.message»''')
	        }
	    }
	
	    for (Diagnostic child : diagnostic.children) {
	        printDiagnostic(child, indent + "  ")
	    }
	}
	
	private def void printTrustViolation(Node node, String indent) {
	    val maxLevel = switch node.trustFactor {
	        case "NONE": 0
	        case "LOW": 1
	        case "MEDIUM": 2
	        case "HIGH": 3
	        case "CRITICAL": 4
	        default: 1
	    }
	
	    val trustFactorLabel =
	    if (node.trustFactor === null) "default/MEDIUM" else node.trustFactor
	
		println('''«indent»[WARNING] Trust-factor violation at «node.name» («trustFactorLabel», max level «maxLevel»)''')

	
	    val edges = newLinkedHashSet
	    edges.addAll(node.inedges)
	    edges.addAll(node.outedges)
	
	    for (Edge edge : edges) {
	        for (EdgeLabel label : edge.edgelabel.filter[level > maxLevel]) {
	            println('''«indent»  Flow «edge.ID»: «label.objective» level «label.level» exceeds the limit''')
	        }
	    }
	}

	

	def dispose() {
		if (transformation !== null) {
			transformation.ruleEngine.dispose
		}
		transformation = null
		return
	}

	// newly added - updated to work with string objective values
	def int levelOf(EList<? extends SecurityLabel> list, String objStr) {
		val l = list.findFirst[objective == objStr]
		l === null ? -1 : l.level // Return -1 if no label found (-1 means no label exists, valid levels are 0-4)
	}
	
	def int levelOfValue(EList<Value> list, String objStr) {
		val l = list.findFirst[objective.getName() == objStr]
		l === null ? -1 : lvl(l.level) // Return -1 if no label found (-1 means no label exists, valid levels are 0-4)
	}

	// newly added 
	def int lvl(Level p) {
		switch p {
			case Level::C: 4 // Critical
			case Level::H: 3 // High
			case Level::M: 2 // Medium
			case Level::L: 1 // Low
			case Level::N: 0 // None
			default: 0
		}
	}

	// reduce(C)=H, reduce(H)=M, reduce(M)=L, reduce(L)=N, reduce(N)=N
	def int reducePrivacyLevel(int level) {
		switch (level) {
			case 4: 3 // C -> H
			case 3: 2 // H -> M
			case 2: 1 // M -> L
			case 1: 0 // L -> N
			case 0: 0 // N -> N
			default: level
		}
	}

	// elevate(N)=L, elevate(L)=M, elevate(M)=H, elevate(H)=C, elevate(C)=C
	def int elevatePrivacyLevel(int level) {
		switch (level) {
			case 0: 1 // N -> L
			case 1: 2 // L -> M
			case 2: 3 // M -> H
			case 3: 4 // H -> C
			case 4: 4 // C -> C
			default: level
		}
	}

	// Generic helper to find ContractBase from NodeResponsibility via traces
	def ContractBase findContract(NodeResponsibility nr) {
		for (trace : edfd2graph.edfdGraphTraces) {
			if (trace.graphElements.contains(nr)) {
				for (edfdElement : trace.edfdElements) {
					if (edfdElement instanceof ContractBase) {
						return edfdElement as ContractBase
					}
				}
			}
		}
		return null
	}
	
	def int getMax(EList<GraphAsset> assets, String objective) {
		// Berechne p_max für alle Contracts, die Input-Assets benötigen
		var pMax = -1 // Initialize with -1 (no label)
		for (ina : assets) {
			val level = levelOf(ina.assetlabel, objective)
			if (level >= 0) { // Only consider actual labels (level >= 0)
				pMax = Math::max(pMax, level)
			}
		}
		return pMax
	}
	
	def int getMaxLevel(EList<Asset> assets) {
		// Berechne p_max für alle Contracts, die Input-Assets benötigen
		var pMax = -1 // Initialize with -1 (no label)
		for (ina : assets) {
			val level = levelOfValue(ina.value,"Privacy")
			if (level >= 0) { // Only consider actual labels (level >= 0)
				pMax = Math::max(pMax, level)
			}
		}
		// If no labels found, default to N (0)
		if (pMax == -1) {
			pMax = 0
		}
		return pMax
	}

	// Set or update a security label for an asset (creates new label if it doesn't exist, updates level if it does)
	// Updated to work with string objective values
	def void setOrUpdateAssetLabel(EList<AssetLabel> list, String objStr, int level) {
		val l = list.findFirst[objective == objStr]

		if (level < 0) { // Level must be at least 0 (N=0 is the minimum valid level, -1 means no label)
			if(l !== null) list.remove(l) // Remove label if level is invalid (< 0)
			return
		}

		if (l === null) {
			val n = GraphFactory.eINSTANCE.createAssetLabel
			n.objective = objStr
			n.level = level
			list += n
		} else {
			l.level = level
		}
	}

	// Set or update a security label for an edge (creates new label if it doesn't exist, updates level if it does)
	// Updated to work with string objective values
	def void setOrUpdateEdgeLabel(EList<EdgeLabel> list, String objStr, int level) {
		val l = list.findFirst[objective == objStr]

		// Level must be at least 0 (N=0 is the minimum valid privacy level, -1 means no label)
		// Only remove labels if level < 0 (invalid)
		if (level < 0) {
			if(l !== null) list.remove(l)
			return
		}

		if (l === null) {
			val n = GraphFactory.eINSTANCE.createEdgeLabel
			n.objective = objStr
			n.level = level
			list += n
		} else {
			l.level = level
		}
	}

	// newly added helper function for printing information during label propagation
	def void logEdge(Edge e) {
		val sb = new StringBuilder

		/* 1️   number + edge-ID */
		sb.append(String.format("%03d  %-20s", e.number, e.ID))

		/* 2️   labels */
		val lbls = e.edgelabel.filter[level >= 0].sortBy[objective].map[o|o.objective + "=" + o.level]
		sb.append("  ").append(
			lbls.empty ? "[no-label]" : lbls.join(", ")
		)

		/* 3️   originating operations (Encrypt, Joiner …)             */
		val ops = e.source.responsibility.filter[r|r.outgoingassets.exists[e.graphassets.contains(it)]].map [
			val contract = findContract(it)
			if (contract instanceof ClassificationFixedContract) {
				"ClassificationFixed"
			} else if (contract instanceof ClassificationVariableContract) {
				"ClassificationVariable"
			} else if (contract instanceof TransformationContract) {
				"Transformation"
			} else if (contract instanceof ClusteringContract) {
				"Clustering"
			} else if (it.contractTypes !== null && !it.contractTypes.empty) {
				it.contractTypes.join("+")
			} else {
				""
			}
		].filter[!it.empty].toSet
		sb.append("  via ").append(
			ops.empty ? "no-rule" : ops.join("+")
		)

		println(sb.toString)
	}
}
