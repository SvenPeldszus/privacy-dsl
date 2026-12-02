/**
 */
package graph.tests;

import graph.GraphFactory;
import graph.Node;

import junit.framework.TestCase;

import junit.textui.TestRunner;

/**
 * <!-- begin-user-doc -->
 * A test case for the model object '<em><b>Node</b></em>'.
 * <!-- end-user-doc -->
 * <p>
 * The following operations are tested:
 * <ul>
 *   <li>{@link graph.Node#PrivacyPolicyViolationHigh(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation High</em>}</li>
 *   <li>{@link graph.Node#PrivacyPolicyViolationLow(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation Low</em>}</li>
 *   <li>{@link graph.Node#ClassificationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Classification Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#JoinerSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Joiner Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#AttackerObservationViolation(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Attacker Observation Violation</em>}</li>
 *   <li>{@link graph.Node#DiscarderSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Discarder Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#BusinessSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Business Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#ComparatorSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Comparator Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#DimensionalityReductionSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Dimensionality Reduction Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#PrivacyPolicyViolationCritical(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation Critical</em>}</li>
 *   <li>{@link graph.Node#PredictionSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Prediction Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#CopierSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Copier Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#DecryptSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Decrypt Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#DecisionMakingSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Decision Making Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#PrivacyPolicyViolationNone(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation None</em>}</li>
 *   <li>{@link graph.Node#PrivacyPolicyViolationMedium(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation Medium</em>}</li>
 *   <li>{@link graph.Node#RecommendationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Recommendation Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#UserSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>User Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#DataGenerationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Data Generation Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#StoreSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Store Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#ClusteringSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Clustering Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#VerifierSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Verifier Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#EncryptSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Encrypt Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#AuthenticatorSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Authenticator Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#ForwardSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Forward Semantic Constraint</em>}</li>
 *   <li>{@link graph.Node#SplitterSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Splitter Semantic Constraint</em>}</li>
 * </ul>
 * </p>
 * @generated
 */
public class NodeTest extends TestCase {

	/**
	 * The fixture for this Node test case.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @generated
	 */
	protected Node fixture = null;

	/**
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @generated
	 */
	public static void main(String[] args) {
		TestRunner.run(NodeTest.class);
	}

	/**
	 * Constructs a new Node test case with the given name.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @generated
	 */
	public NodeTest(String name) {
		super(name);
	}

	/**
	 * Sets the fixture for this Node test case.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @generated
	 */
	protected void setFixture(Node fixture) {
		this.fixture = fixture;
	}

	/**
	 * Returns the fixture for this Node test case.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @generated
	 */
	protected Node getFixture() {
		return fixture;
	}

	/**
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see junit.framework.TestCase#setUp()
	 * @generated
	 */
	@Override
	protected void setUp() throws Exception {
		setFixture(GraphFactory.eINSTANCE.createNode());
	}

	/**
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see junit.framework.TestCase#tearDown()
	 * @generated
	 */
	@Override
	protected void tearDown() throws Exception {
		setFixture(null);
	}

	/**
	 * Tests the '{@link graph.Node#PrivacyPolicyViolationHigh(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation High</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#PrivacyPolicyViolationHigh(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testPrivacyPolicyViolationHigh__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#PrivacyPolicyViolationLow(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation Low</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#PrivacyPolicyViolationLow(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testPrivacyPolicyViolationLow__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#ClassificationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Classification Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#ClassificationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testClassificationSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#CopierSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Copier Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#CopierSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testCopierSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#VerifierSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Verifier Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#VerifierSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testVerifierSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#BusinessSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Business Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#BusinessSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testBusinessSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#EncryptSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Encrypt Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#EncryptSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testEncryptSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#JoinerSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Joiner Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#JoinerSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testJoinerSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#DecryptSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Decrypt Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#DecryptSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testDecryptSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#DecisionMakingSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Decision Making Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#DecisionMakingSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testDecisionMakingSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#PrivacyPolicyViolationNone(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation None</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#PrivacyPolicyViolationNone(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testPrivacyPolicyViolationNone__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#PrivacyPolicyViolationMedium(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation Medium</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#PrivacyPolicyViolationMedium(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testPrivacyPolicyViolationMedium__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#RecommendationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Recommendation Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#RecommendationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testRecommendationSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#StoreSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Store Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#StoreSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testStoreSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#ClusteringSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Clustering Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#ClusteringSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testClusteringSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#ComparatorSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Comparator Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#ComparatorSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testComparatorSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#DimensionalityReductionSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Dimensionality Reduction Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#DimensionalityReductionSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testDimensionalityReductionSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#PrivacyPolicyViolationCritical(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Privacy Policy Violation Critical</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#PrivacyPolicyViolationCritical(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testPrivacyPolicyViolationCritical__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#PredictionSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Prediction Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#PredictionSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testPredictionSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#DiscarderSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Discarder Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#DiscarderSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testDiscarderSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#AttackerObservationViolation(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Attacker Observation Violation</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#AttackerObservationViolation(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testAttackerObservationViolation__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#SplitterSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Splitter Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#SplitterSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testSplitterSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#ForwardSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Forward Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#ForwardSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testForwardSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#AuthenticatorSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Authenticator Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#AuthenticatorSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testAuthenticatorSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#UserSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>User Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#UserSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testUserSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

	/**
	 * Tests the '{@link graph.Node#DataGenerationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map) <em>Data Generation Semantic Constraint</em>}' operation.
	 * <!-- begin-user-doc -->
	 * <!-- end-user-doc -->
	 * @see graph.Node#DataGenerationSemanticConstraint(org.eclipse.emf.common.util.DiagnosticChain, java.util.Map)
	 * @generated
	 */
	public void testDataGenerationSemanticConstraint__DiagnosticChain_Map() {
		// TODO: implement this operation test method
		// Ensure that you remove @generated or mark it @generated NOT
		fail();
	}

} //NodeTest
