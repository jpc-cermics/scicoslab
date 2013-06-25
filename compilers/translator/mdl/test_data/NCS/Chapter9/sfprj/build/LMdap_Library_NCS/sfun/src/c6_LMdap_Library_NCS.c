/* Include files */
#include "LMdap_Library_NCS_sfun.h"
#include "c6_LMdap_Library_NCS.h"
#define CHARTINSTANCE_CHARTNUMBER       (chartInstance->chartNumber)
#define CHARTINSTANCE_INSTANCENUMBER    (chartInstance->instanceNumber)
#include "LMdap_Library_NCS_sfun_debug_macros.h"

/* Type Definitions */

/* Named Constants */
#define c6_IN_NO_ACTIVE_CHILD           (0)

/* Variable Declarations */

/* Variable Definitions */

/* Function Declarations */
static void initialize_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void
initialize_params_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void enable_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void disable_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void finalize_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void sf_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance);
static void init_script_number_translation(uint32_T c6_machineNumber, uint32_T
 c6_chartNumber);
static real_T c6_mpower(SFc6_LMdap_Library_NCSInstanceStruct *chartInstance,
 real_T c6_a);
static const mxArray *c6_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_b_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_c_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_d_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_e_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_f_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_g_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_h_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_i_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_j_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_k_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_l_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_m_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_n_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_o_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_p_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_q_sf_marshall(void *chartInstanceVoid, void *c6_u);
static const mxArray *c6_r_sf_marshall(void *chartInstanceVoid, void *c6_u);
static void c6_info_helper(SFc6_LMdap_Library_NCSInstanceStruct *chartInstance,
 c6_ResolvedFunctionInfo c6_info[52]);
static void init_dsm_address_info(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance);

/* Function Definitions */
static void initialize_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  _sfTime_ = (real_T)ssGetT(chartInstance->S);
  chartInstance->c6_is_active_c6_LMdap_Library_NCS = 0U;
}

static void
initialize_params_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

static void enable_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

static void disable_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

static void finalize_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

static void sf_c6_LMdap_Library_NCS(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
  int32_T c6_i0;
  uint8_T c6_previousEvent;
  int32_T c6_i1;
  real_T c6_e[2];
  real_T c6_Njets;
  real_T c6_DB;
  real_T c6_alph;
  real_T c6_alphs;
  real_T c6_u;
  real_T c6_x3;
  real_T c6_x2;
  real_T c6_x1;
  real_T c6_accels;
  real_T c6_accel;
  real_T c6_ac;
  real_T c6_tcalc;
  real_T c6_tcalc1;
  real_T c6_Coastfct2;
  real_T c6_Firefct2;
  real_T c6_Coastfct1;
  real_T c6_Firefct1;
  real_T c6_A;
  real_T c6_B;
  real_T c6_x;
  real_T c6_y;
  real_T c6_b_A;
  real_T c6_b_B;
  real_T c6_b_x;
  real_T c6_b_y;
  real_T c6_c_y;
  real_T c6_c_A;
  real_T c6_c_B;
  real_T c6_c_x;
  real_T c6_d_y;
  real_T c6_e_y;
  real_T c6_d_A;
  real_T c6_d_B;
  real_T c6_d_x;
  real_T c6_f_y;
  real_T c6_g_y;
  real_T c6_e_A;
  real_T c6_e_B;
  real_T c6_e_x;
  real_T c6_h_y;
  real_T c6_i_y;
  real_T c6_f_A;
  real_T c6_f_B;
  real_T c6_f_x;
  real_T c6_j_y;
  real_T c6_g_A;
  real_T c6_g_B;
  real_T c6_g_x;
  real_T c6_k_y;
  real_T c6_h_A;
  real_T c6_h_B;
  real_T c6_h_x;
  real_T c6_l_y;
  real_T c6_i_A;
  real_T c6_i_B;
  real_T c6_i_x;
  real_T c6_m_y;
  real_T c6_n_y;
  real_T c6_j_x;
  real_T c6_o_y;
  real_T c6_k_x;
  int32_T c6_i2;
  static char c6_cv0[31] = { 'E', 'm', 'b', 'e', 'd', 'd', 'e', 'd', 'M', 'A',
    'T', 'L', 'A', 'B', ':', 's', 'q', 'r', 't', ':', 'd',
    'o', 'm', 'a', 'i', 'n', 'E', 'r', 'r', 'o', 'r' };
  char c6_b_x1[31];
  int32_T c6_i3;
  static char c6_cv1[77] = { 'D', 'o', 'm', 'a', 'i', 'n', ' ', 'e', 'r', 'r',
    'o', 'r', '.', ' ', 'T', 'o', ' ', 'c', 'o', 'm', 'p',
    'u', 't', 'e', ' ', 'c', 'o', 'm', 'p', 'l', 'e', 'x', ' ', 'r', 'e', 's',
    'u', 'l', 't', 's', ' ', 'f',
    'r', 'o', 'm', ' ', 'r', 'e', 'a', 'l', ' ', 'x', ',', ' ', 'u', 's', 'e',
    ' ', '\'', 's', 'q', 'r', 't'
    , '(', 'c', 'o', 'm', 'p', 'l', 'e', 'x', '(', 'x', ')', ')', '\'', '.' };
  char c6_b_x2[77];
  int32_T c6_i4;
  char c6_b_u[31];
  const mxArray *c6_p_y = NULL;
  int32_T c6_i5;
  char c6_c_u[77];
  const mxArray *c6_q_y = NULL;
  real_T *c6_b_Njets;
  real_T *c6_b_DB;
  real_T *c6_b_alph;
  real_T *c6_b_alphs;
  real_T *c6_b_Firefct1;
  real_T *c6_b_Coastfct1;
  real_T *c6_b_Firefct2;
  real_T *c6_b_Coastfct2;
  real_T *c6_b_tcalc1;
  real_T *c6_b_tcalc;
  real_T (*c6_b_e)[2];
  c6_b_Coastfct2 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 4);
  c6_b_alph = (real_T *)ssGetInputPortSignal(chartInstance->S, 3);
  c6_b_Firefct1 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
  c6_b_Coastfct1 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 2);
  c6_b_Firefct2 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
  c6_b_Njets = (real_T *)ssGetInputPortSignal(chartInstance->S, 1);
  c6_b_DB = (real_T *)ssGetInputPortSignal(chartInstance->S, 2);
  c6_b_tcalc1 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 5);
  c6_b_alphs = (real_T *)ssGetInputPortSignal(chartInstance->S, 4);
  c6_b_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 0);
  c6_b_tcalc = (real_T *)ssGetOutputPortSignal(chartInstance->S, 6);
  _sfTime_ = (real_T)ssGetT(chartInstance->S);
  for(c6_i0 = 0; c6_i0 < 2; c6_i0 = c6_i0 + 1) {
    _SFD_DATA_RANGE_CHECK((*c6_b_e)[c6_i0], 0U);
  }
  _SFD_DATA_RANGE_CHECK(*c6_b_Njets, 4U);
  _SFD_DATA_RANGE_CHECK(*c6_b_DB, 2U);
  _SFD_DATA_RANGE_CHECK(*c6_b_alph, 1U);
  _SFD_DATA_RANGE_CHECK(*c6_b_alphs, 7U);
  _SFD_DATA_RANGE_CHECK(*c6_b_Firefct1, 8U);
  _SFD_DATA_RANGE_CHECK(*c6_b_Coastfct1, 3U);
  _SFD_DATA_RANGE_CHECK(*c6_b_Firefct2, 9U);
  _SFD_DATA_RANGE_CHECK(*c6_b_Coastfct2, 10U);
  _SFD_DATA_RANGE_CHECK(*c6_b_tcalc1, 5U);
  _SFD_DATA_RANGE_CHECK(*c6_b_tcalc, 6U);
  c6_previousEvent = _sfEvent_;
  _sfEvent_ = CALL_EVENT;
  _SFD_CC_CALL(CHART_ENTER_DURING_FUNCTION_TAG,1);
  for(c6_i1 = 0; c6_i1 < 2; c6_i1 = c6_i1 + 1) {
    c6_e[c6_i1] = (*c6_b_e)[c6_i1];
  }
  c6_Njets = *c6_b_Njets;
  c6_DB = *c6_b_DB;
  c6_alph = *c6_b_alph;
  c6_alphs = *c6_b_alphs;
  sf_debug_symbol_scope_push(18U, 0U);
  sf_debug_symbol_scope_add("u", &c6_u, c6_r_sf_marshall);
  sf_debug_symbol_scope_add("x3", &c6_x3, c6_q_sf_marshall);
  sf_debug_symbol_scope_add("x2", &c6_x2, c6_p_sf_marshall);
  sf_debug_symbol_scope_add("x1", &c6_x1, c6_o_sf_marshall);
  sf_debug_symbol_scope_add("accels", &c6_accels, c6_n_sf_marshall);
  sf_debug_symbol_scope_add("accel", &c6_accel, c6_m_sf_marshall);
  sf_debug_symbol_scope_add("ac", &c6_ac, c6_l_sf_marshall);
  sf_debug_symbol_scope_add("tcalc", &c6_tcalc, c6_k_sf_marshall);
  sf_debug_symbol_scope_add("tcalc1", &c6_tcalc1, c6_j_sf_marshall);
  sf_debug_symbol_scope_add("Coastfct2", &c6_Coastfct2, c6_i_sf_marshall);
  sf_debug_symbol_scope_add("Firefct2", &c6_Firefct2, c6_h_sf_marshall);
  sf_debug_symbol_scope_add("Coastfct1", &c6_Coastfct1, c6_g_sf_marshall);
  sf_debug_symbol_scope_add("Firefct1", &c6_Firefct1, c6_f_sf_marshall);
  sf_debug_symbol_scope_add("alphs", &c6_alphs, c6_e_sf_marshall);
  sf_debug_symbol_scope_add("alph", &c6_alph, c6_d_sf_marshall);
  sf_debug_symbol_scope_add("DB", &c6_DB, c6_c_sf_marshall);
  sf_debug_symbol_scope_add("Njets", &c6_Njets, c6_b_sf_marshall);
  sf_debug_symbol_scope_add("e", &c6_e, c6_sf_marshall);
  CV_EML_FCN(0, 0);
  /*  Time at full accel for e_dot = 0 (cross the e axis) is tcalc1. */
  /*     (This time is positive in RHP and negative in the LHP, and */
  /*     this is accounted for in the calculation of the total on time */
  /*     in the Stateflow chart). */
  /*  The intersection of the switch curve and the "on" trajectory */
  /*     determines the value of xdot at the switch curve.  This value */
  /*     divided by the acceleration is the time needed to go from */
  /*     the e axis crossing to the switch curve (tcalc).  The two times */
  /*     tcalc and tcalc1 are added together in the State Chart.   */
  /*     Note that the square plus or minus value are accounted for */
  /*     in the State Chart (when in the RHP we add  tcalc and tcalc1,  */
  /*     and in the LHP we subtract tcalc1 (which is <0) from  */
  /*     tcalc (>0 always). */
  /*     Constants used in the calculations: */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,20);
  c6_A = 2.0 * c6_alphs;
  c6_B = c6_alph + c6_alphs;
  c6_x = c6_A;
  c6_y = c6_B;
  c6_ac = c6_x / c6_y;
  /*     Changable constants used in the calculation: */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,23);
  c6_accel = c6_Njets * c6_alph;
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,24);
  c6_accels = c6_Njets * c6_alphs;
  /*    Evaluate the location in the phase plane w.r.t the 4 parabolas: */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,27);
  c6_b_A = c6_mpower(chartInstance, c6_e[1]);
  c6_b_B = 2.0 * c6_accel;
  c6_b_x = c6_b_A;
  c6_b_y = c6_b_B;
  c6_c_y = c6_b_x / c6_b_y;
  c6_Firefct1 = (c6_e[0] - c6_DB) + c6_c_y;
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,28);
  c6_c_A = c6_mpower(chartInstance, c6_e[1]);
  c6_c_B = 2.0 * c6_accels;
  c6_c_x = c6_c_A;
  c6_d_y = c6_c_B;
  c6_e_y = c6_c_x / c6_d_y;
  c6_Coastfct1 = (c6_e[0] - c6_DB) - c6_e_y;
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,29);
  c6_d_A = c6_mpower(chartInstance, c6_e[1]);
  c6_d_B = 2.0 * c6_accel;
  c6_d_x = c6_d_A;
  c6_f_y = c6_d_B;
  c6_g_y = c6_d_x / c6_f_y;
  c6_Firefct2 = (c6_e[0] + c6_DB) - c6_g_y;
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,30);
  c6_e_A = c6_mpower(chartInstance, c6_e[1]);
  c6_e_B = 2.0 * c6_accels;
  c6_e_x = c6_e_A;
  c6_h_y = c6_e_B;
  c6_i_y = c6_e_x / c6_h_y;
  c6_Coastfct2 = (c6_e[0] + c6_DB) + c6_i_y;
  /*    Compute the on time for a jet firing based on phase plane locations: */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,34);
  c6_f_A = c6_e[0];
  c6_f_B = c6_accel;
  c6_f_x = c6_f_A;
  c6_j_y = c6_f_B;
  c6_x1 = c6_f_x / c6_j_y;
  /*  Scal position for jet on time calc. */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,35);
  c6_g_A = c6_e[1];
  c6_g_B = c6_accel;
  c6_g_x = c6_g_A;
  c6_k_y = c6_g_B;
  c6_x2 = c6_g_x / c6_k_y;
  /*  Time at full accel for e_dot = 0. */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,36);
  c6_h_A = c6_DB;
  c6_h_B = c6_accel;
  c6_h_x = c6_h_A;
  c6_l_y = c6_h_B;
  c6_x3 = c6_h_x / c6_l_y;
  /*  Scale Dead Band for on time calc. */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,37);
  c6_tcalc1 = c6_x2;
  /*  Time to reach the e axis from edot. */
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,38);
  c6_i_A = c6_mpower(chartInstance, c6_x2);
  c6_i_B = 2.0;
  c6_i_x = c6_i_A;
  c6_m_y = c6_i_B;
  c6_n_y = c6_i_x / c6_m_y;
  c6_j_x = c6_x1;
  c6_o_y = fabs(c6_j_x);
  c6_u = ((c6_o_y + c6_n_y) - c6_x3) * c6_ac;
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,39);
  c6_k_x = c6_u * (real_T)(c6_u >= 0.0);
  c6_tcalc = c6_k_x;
  if(c6_tcalc < 0.0) {
    for(c6_i2 = 0; c6_i2 < 31; c6_i2 = c6_i2 + 1) {
      c6_b_x1[c6_i2] = c6_cv0[c6_i2];
    }
    for(c6_i3 = 0; c6_i3 < 77; c6_i3 = c6_i3 + 1) {
      c6_b_x2[c6_i3] = c6_cv1[c6_i3];
    }
    for(c6_i4 = 0; c6_i4 < 31; c6_i4 = c6_i4 + 1) {
      c6_b_u[c6_i4] = c6_b_x1[c6_i4];
    }
    c6_p_y = NULL;
    sf_mex_assign(&c6_p_y, sf_mex_create(&c6_b_u, "y", 8, 0U, 1U, 2, 1, 31));
    for(c6_i5 = 0; c6_i5 < 77; c6_i5 = c6_i5 + 1) {
      c6_c_u[c6_i5] = c6_b_x2[c6_i5];
    }
    c6_q_y = NULL;
    sf_mex_assign(&c6_q_y, sf_mex_create(&c6_c_u, "y", 8, 0U, 1U, 2, 1, 77));
    sf_mex_call("error", 0U, 2U, 14, c6_p_y, 14, c6_q_y);
  }
  c6_tcalc = sqrt(c6_tcalc);
  _SFD_EML_CALL(STATE_DURING_DURING_ACTION_TAG,0,-39);
  sf_debug_symbol_scope_pop();
  *c6_b_Firefct1 = c6_Firefct1;
  *c6_b_Coastfct1 = c6_Coastfct1;
  *c6_b_Firefct2 = c6_Firefct2;
  *c6_b_Coastfct2 = c6_Coastfct2;
  *c6_b_tcalc1 = c6_tcalc1;
  *c6_b_tcalc = c6_tcalc;
  _SFD_CC_CALL(EXIT_OUT_OF_FUNCTION_TAG,1);
  _sfEvent_ = c6_previousEvent;
  sf_debug_check_for_state_inconsistency(_LMdap_Library_NCSMachineNumber_,
   chartInstance->chartNumber, chartInstance->instanceNumber);
}

static void init_script_number_translation(uint32_T c6_machineNumber, uint32_T
 c6_chartNumber)
{
}

static real_T c6_mpower(SFc6_LMdap_Library_NCSInstanceStruct *chartInstance,
 real_T c6_a)
{
  real_T c6_b_a;
  real_T c6_b;
  real_T c6_ak;
  real_T c6_bk;
  real_T c6_x;
  real_T c6_b_x;
  int32_T c6_i6;
  static char c6_cv2[32] = { 'E', 'm', 'b', 'e', 'd', 'd', 'e', 'd', 'M', 'A',
    'T', 'L', 'A', 'B', ':', 'p', 'o', 'w', 'e', 'r', ':',
    'd', 'o', 'm', 'a', 'i', 'n', 'E', 'r', 'r', 'o', 'r' };
  char c6_x1[32];
  int32_T c6_i7;
  static char c6_cv3[102] = { 'D', 'o', 'm', 'a', 'i', 'n', ' ', 'e', 'r', 'r',
    'o', 'r', '.', ' ', 'T', 'o', ' ', 'c', 'o', 'm', 'p'
    , 'u', 't', 'e', ' ', 'c', 'o', 'm', 'p', 'l', 'e', 'x', ' ', 'r', 'e', 's',
    'u', 'l', 't', 's', ',',
    ' ', 'm', 'a', 'k', 'e', ' ', 'a', 't', ' ', 'l', 'e', 'a', 's', 't', ' ',
    'o', 'n', 'e', ' ', 'i', 'n'
    , 'p', 'u', 't', ' ', 'c', 'o', 'm', 'p', 'l', 'e', 'x', ',', ' ', 'e', '.',
    'g', '.', ' ', '\'', 'p',
    'o', 'w', 'e', 'r', '(', 'c', 'o', 'm', 'p', 'l', 'e', 'x', '(', 'a', ')',
    ',', 'b', ')', '\'', '.' };
  char c6_x2[102];
  int32_T c6_i8;
  char c6_u[32];
  const mxArray *c6_y = NULL;
  int32_T c6_i9;
  char c6_b_u[102];
  const mxArray *c6_b_y = NULL;
  c6_b_a = c6_a;
  c6_b = 2.0;
  c6_ak = c6_b_a;
  c6_bk = c6_b;
  if(c6_ak < 0.0) {
    c6_x = c6_bk;
    c6_b_x = c6_x;
    c6_b_x = floor(c6_b_x);
    if(c6_b_x != c6_bk) {
      for(c6_i6 = 0; c6_i6 < 32; c6_i6 = c6_i6 + 1) {
        c6_x1[c6_i6] = c6_cv2[c6_i6];
      }
      for(c6_i7 = 0; c6_i7 < 102; c6_i7 = c6_i7 + 1) {
        c6_x2[c6_i7] = c6_cv3[c6_i7];
      }
      for(c6_i8 = 0; c6_i8 < 32; c6_i8 = c6_i8 + 1) {
        c6_u[c6_i8] = c6_x1[c6_i8];
      }
      c6_y = NULL;
      sf_mex_assign(&c6_y, sf_mex_create(&c6_u, "y", 8, 0U, 1U, 2, 1, 32));
      for(c6_i9 = 0; c6_i9 < 102; c6_i9 = c6_i9 + 1) {
        c6_b_u[c6_i9] = c6_x2[c6_i9];
      }
      c6_b_y = NULL;
      sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 8, 0U, 1U, 2, 1, 102));
      sf_mex_call("error", 0U, 2U, 14, c6_y, 14, c6_b_y);
    }
  }
  return pow(c6_ak, c6_bk);
}

static const mxArray *c6_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  int32_T c6_i10;
  real_T c6_b_u[2];
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  for(c6_i10 = 0; c6_i10 < 2; c6_i10 = c6_i10 + 1) {
    c6_b_u[c6_i10] = (*((real_T (*)[2])c6_u))[c6_i10];
  }
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 1U, 1, 2));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_b_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_c_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_d_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_e_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_f_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_g_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_h_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_i_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_j_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_k_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_l_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_m_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_n_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_o_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_p_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_q_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

static const mxArray *c6_r_sf_marshall(void *chartInstanceVoid, void *c6_u)
{
  const mxArray *c6_y = NULL;
  real_T c6_b_u;
  const mxArray *c6_b_y = NULL;
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *)chartInstanceVoid;
  c6_y = NULL;
  c6_b_u = *((real_T *)c6_u);
  c6_b_y = NULL;
  sf_mex_assign(&c6_b_y, sf_mex_create(&c6_b_u, "y", 0, 0U, 0U, 0));
  sf_mex_assign(&c6_y, c6_b_y);
  return c6_y;
}

const mxArray *sf_c6_LMdap_Library_NCS_get_eml_resolved_functions_info(void)
{
  const mxArray *c6_nameCaptureInfo = NULL;
  c6_ResolvedFunctionInfo c6_info[52];
  const mxArray *c6_m0 = NULL;
  int32_T c6_i11;
  c6_ResolvedFunctionInfo *c6_r0;
  c6_nameCaptureInfo = NULL;
  c6_info_helper(c6_nameCaptureInfo, c6_info);
  sf_mex_assign(&c6_m0, sf_mex_createstruct("nameCaptureInfo", 1, 52));
  for(c6_i11 = 0; c6_i11 < 52; c6_i11 = c6_i11 + 1) {
    c6_r0 = &c6_info[c6_i11];
    sf_mex_addfield(c6_m0, sf_mex_create(c6_r0->context, "nameCaptureInfo", 13,
      0U, 0U, 2, 1, strlen(c6_r0->context)), "context",
     "nameCaptureInfo", c6_i11);
    sf_mex_addfield(c6_m0, sf_mex_create(c6_r0->name, "nameCaptureInfo", 13, 0U,
      0U, 2, 1, strlen(c6_r0->name)), "name",
     "nameCaptureInfo", c6_i11);
    sf_mex_addfield(c6_m0, sf_mex_create(c6_r0->dominantType, "nameCaptureInfo",
      13, 0U, 0U, 2, 1, strlen(c6_r0->dominantType)),
     "dominantType", "nameCaptureInfo", c6_i11);
    sf_mex_addfield(c6_m0, sf_mex_create(c6_r0->resolved, "nameCaptureInfo", 13,
      0U, 0U, 2, 1, strlen(c6_r0->resolved)), "resolved",
     "nameCaptureInfo", c6_i11);
    sf_mex_addfield(c6_m0, sf_mex_create(&c6_r0->fileLength, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileLength", "nameCaptureInfo", c6_i11);
    sf_mex_addfield(c6_m0, sf_mex_create(&c6_r0->fileTime1, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileTime1", "nameCaptureInfo", c6_i11);
    sf_mex_addfield(c6_m0, sf_mex_create(&c6_r0->fileTime2, "nameCaptureInfo",
      7, 0U, 0U, 0), "fileTime2", "nameCaptureInfo", c6_i11);
  }
  sf_mex_assign(&c6_nameCaptureInfo, c6_m0);
  return c6_nameCaptureInfo;
}

static void c6_info_helper(SFc6_LMdap_Library_NCSInstanceStruct *chartInstance,
 c6_ResolvedFunctionInfo c6_info[52])
{
  c6_info[0].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/length.m";
  c6_info[0].name = "size";
  c6_info[0].dominantType = "double";
  c6_info[0].resolved = "[B]size";
  c6_info[0].fileLength = 0U;
  c6_info[0].fileTime1 = 0U;
  c6_info[0].fileTime2 = 0U;
  c6_info[1].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c6_info[1].name = "isstruct";
  c6_info[1].dominantType = "double";
  c6_info[1].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isstruct.m";
  c6_info[1].fileLength = 179U;
  c6_info[1].fileTime1 = 1160446624U;
  c6_info[1].fileTime2 = 0U;
  c6_info[2].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/length.m";
  c6_info[2].name = "eq";
  c6_info[2].dominantType = "double";
  c6_info[2].resolved = "[B]eq";
  c6_info[2].fileLength = 0U;
  c6_info[2].fileTime1 = 0U;
  c6_info[2].fileTime2 = 0U;
  c6_info[3].context = "";
  c6_info[3].name = "mrdivide";
  c6_info[3].dominantType = "double";
  c6_info[3].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mrdivide.m";
  c6_info[3].fileLength = 653U;
  c6_info[3].fileTime1 = 1160446802U;
  c6_info[3].fileTime2 = 0U;
  c6_info[4].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mrdivide.m";
  c6_info[4].name = "rdivide";
  c6_info[4].dominantType = "double";
  c6_info[4].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/rdivide.m";
  c6_info[4].fileLength = 4533U;
  c6_info[4].fileTime1 = 1177099748U;
  c6_info[4].fileTime2 = 0U;
  c6_info[5].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isscalar.m";
  c6_info[5].name = "length";
  c6_info[5].dominantType = "double";
  c6_info[5].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/length.m";
  c6_info[5].fileLength = 347U;
  c6_info[5].fileTime1 = 1163970770U;
  c6_info[5].fileTime2 = 0U;
  c6_info[6].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/rdivide.m";
  c6_info[6].name = "isnumeric";
  c6_info[6].dominantType = "double";
  c6_info[6].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isnumeric.m";
  c6_info[6].fileLength = 250U;
  c6_info[6].fileTime1 = 1160446622U;
  c6_info[6].fileTime2 = 0U;
  c6_info[7].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/power.m";
  c6_info[7].name = "eml_error";
  c6_info[7].dominantType = "char";
  c6_info[7].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_error.m";
  c6_info[7].fileLength = 585U;
  c6_info[7].fileTime1 = 1177099720U;
  c6_info[7].fileTime2 = 0U;
  c6_info[8].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/length.m";
  c6_info[8].name = "eml_numel";
  c6_info[8].dominantType = "double";
  c6_info[8].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_numel.m";
  c6_info[8].fileLength = 278U;
  c6_info[8].fileTime1 = 1163970802U;
  c6_info[8].fileTime2 = 0U;
  c6_info[9].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c6_info[9].name = "zeros";
  c6_info[9].dominantType = "double";
  c6_info[9].resolved = "[B]zeros";
  c6_info[9].fileLength = 0U;
  c6_info[9].fileTime1 = 0U;
  c6_info[9].fileTime2 = 0U;
  c6_info[10].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c6_info[10].name = "cast";
  c6_info[10].dominantType = "double";
  c6_info[10].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/cast.m";
  c6_info[10].fileLength = 907U;
  c6_info[10].fileTime1 = 1160446618U;
  c6_info[10].fileTime2 = 0U;
  c6_info[11].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/abs.m";
  c6_info[11].name = "not";
  c6_info[11].dominantType = "logical";
  c6_info[11].resolved = "[B]not";
  c6_info[11].fileLength = 0U;
  c6_info[11].fileTime1 = 0U;
  c6_info[11].fileTime2 = 0U;
  c6_info[12].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/abs.m";
  c6_info[12].name = "islogical";
  c6_info[12].dominantType = "double";
  c6_info[12].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/islogical.m";
  c6_info[12].fileLength = 186U;
  c6_info[12].fileTime1 = 1160446622U;
  c6_info[12].fileTime2 = 0U;
  c6_info[13].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c6_info[13].name = "eml_assert_valid_size_arg";
  c6_info[13].dominantType = "double";
  c6_info[13].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m";
  c6_info[13].fileLength = 1097U;
  c6_info[13].fileTime1 = 1163970788U;
  c6_info[13].fileTime2 = 0U;
  c6_info[14].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/power.m";
  c6_info[14].name = "eml_scalexp_size";
  c6_info[14].dominantType = "double";
  c6_info[14].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_scalexp_size.m";
  c6_info[14].fileLength = 923U;
  c6_info[14].fileTime1 = 1160446756U;
  c6_info[14].fileTime2 = 0U;
  c6_info[15].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c6_info[15].name = "imag";
  c6_info[15].dominantType = "double";
  c6_info[15].resolved = "[B]imag";
  c6_info[15].fileLength = 0U;
  c6_info[15].fileTime1 = 0U;
  c6_info[15].fileTime2 = 0U;
  c6_info[16].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mrdivide.m";
  c6_info[16].name = "nargin";
  c6_info[16].dominantType = "";
  c6_info[16].resolved = "[B]nargin";
  c6_info[16].fileLength = 0U;
  c6_info[16].fileTime1 = 0U;
  c6_info[16].fileTime2 = 0U;
  c6_info[17].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_scalexp_size.m";
  c6_info[17].name = "eml_scalexp_compatible";
  c6_info[17].dominantType = "double";
  c6_info[17].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_scalexp_compatible.m";
  c6_info[17].fileLength = 422U;
  c6_info[17].fileTime1 = 1160446754U;
  c6_info[17].fileTime2 = 0U;
  c6_info[18].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/power.m";
  c6_info[18].name = "floor";
  c6_info[18].dominantType = "double";
  c6_info[18].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/floor.m";
  c6_info[18].fileLength = 595U;
  c6_info[18].fileTime1 = 1163970736U;
  c6_info[18].fileTime2 = 0U;
  c6_info[19].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/false.m";
  c6_info[19].name = "lt";
  c6_info[19].dominantType = "double";
  c6_info[19].resolved = "[B]lt";
  c6_info[19].fileLength = 0U;
  c6_info[19].fileTime1 = 0U;
  c6_info[19].fileTime2 = 0U;
  c6_info[20].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_numel.m";
  c6_info[20].name = "numel";
  c6_info[20].dominantType = "double";
  c6_info[20].resolved = "[B]numel";
  c6_info[20].fileLength = 0U;
  c6_info[20].fileTime1 = 0U;
  c6_info[20].fileTime2 = 0U;
  c6_info[21].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c6_info[21].name = "eml_is_float_class";
  c6_info[21].dominantType = "char";
  c6_info[21].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_float_class.m";
  c6_info[21].fileLength = 273U;
  c6_info[21].fileTime1 = 1160446744U;
  c6_info[21].fileTime2 = 0U;
  c6_info[22].context = "";
  c6_info[22].name = "minus";
  c6_info[22].dominantType = "double";
  c6_info[22].resolved = "[B]minus";
  c6_info[22].fileLength = 0U;
  c6_info[22].fileTime1 = 0U;
  c6_info[22].fileTime2 = 0U;
  c6_info[23].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mpower.m";
  c6_info[23].name = "power";
  c6_info[23].dominantType = "double";
  c6_info[23].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/power.m";
  c6_info[23].fileLength = 4842U;
  c6_info[23].fileTime1 = 1177099746U;
  c6_info[23].fileTime2 = 0U;
  c6_info[24].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c6_info[24].name = "real";
  c6_info[24].dominantType = "double";
  c6_info[24].resolved = "[B]real";
  c6_info[24].fileLength = 0U;
  c6_info[24].fileTime1 = 0U;
  c6_info[24].fileTime2 = 0U;
  c6_info[25].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isnumeric.m";
  c6_info[25].name = "isa";
  c6_info[25].dominantType = "double";
  c6_info[25].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c6_info[25].fileLength = 791U;
  c6_info[25].fileTime1 = 1160446618U;
  c6_info[25].fileTime2 = 0U;
  c6_info[26].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_float_class.m";
  c6_info[26].name = "ischar";
  c6_info[26].dominantType = "char";
  c6_info[26].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/strfun/ischar.m";
  c6_info[26].fileLength = 244U;
  c6_info[26].fileTime1 = 1160446834U;
  c6_info[26].fileTime2 = 0U;
  c6_info[27].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/abs.m";
  c6_info[27].name = "eml_isa_uint";
  c6_info[27].dominantType = "double";
  c6_info[27].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_isa_uint.m";
  c6_info[27].fileLength = 288U;
  c6_info[27].fileTime1 = 1163970798U;
  c6_info[27].fileTime2 = 0U;
  c6_info[28].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/false.m";
  c6_info[28].name = "logical";
  c6_info[28].dominantType = "double";
  c6_info[28].resolved = "[B]logical";
  c6_info[28].fileLength = 0U;
  c6_info[28].fileTime1 = 0U;
  c6_info[28].fileTime2 = 0U;
  c6_info[29].context = "";
  c6_info[29].name = "mpower";
  c6_info[29].dominantType = "double";
  c6_info[29].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mpower.m";
  c6_info[29].fileLength = 3116U;
  c6_info[29].fileTime1 = 1177099746U;
  c6_info[29].fileTime2 = 0U;
  c6_info[30].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c6_info[30].name = "class";
  c6_info[30].dominantType = "char";
  c6_info[30].resolved = "[B]class";
  c6_info[30].fileLength = 0U;
  c6_info[30].fileTime1 = 0U;
  c6_info[30].fileTime2 = 0U;
  c6_info[31].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c6_info[31].name = "ne";
  c6_info[31].dominantType = "double";
  c6_info[31].resolved = "[B]ne";
  c6_info[31].fileLength = 0U;
  c6_info[31].fileTime1 = 0U;
  c6_info[31].fileTime2 = 0U;
  c6_info[32].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c6_info[32].name = "false";
  c6_info[32].dominantType = "";
  c6_info[32].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/false.m";
  c6_info[32].fileLength = 631U;
  c6_info[32].fileTime1 = 1163970766U;
  c6_info[32].fileTime2 = 0U;
  c6_info[33].context = "";
  c6_info[33].name = "mtimes";
  c6_info[33].dominantType = "double";
  c6_info[33].resolved = "[B]mtimes";
  c6_info[33].fileLength = 0U;
  c6_info[33].fileTime1 = 0U;
  c6_info[33].fileTime2 = 0U;
  c6_info[34].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mrdivide.m";
  c6_info[34].name = "ge";
  c6_info[34].dominantType = "double";
  c6_info[34].resolved = "[B]ge";
  c6_info[34].fileLength = 0U;
  c6_info[34].fileTime1 = 0U;
  c6_info[34].fileTime2 = 0U;
  c6_info[35].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/floor.m";
  c6_info[35].name = "isempty";
  c6_info[35].dominantType = "double";
  c6_info[35].resolved = "[B]isempty";
  c6_info[35].fileLength = 0U;
  c6_info[35].fileTime1 = 0U;
  c6_info[35].fileTime2 = 0U;
  c6_info[36].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isscalar.m";
  c6_info[36].name = "gt";
  c6_info[36].dominantType = "double";
  c6_info[36].resolved = "[B]gt";
  c6_info[36].fileLength = 0U;
  c6_info[36].fileTime1 = 0U;
  c6_info[36].fileTime2 = 0U;
  c6_info[37].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/power.m";
  c6_info[37].name = "eml_alloc";
  c6_info[37].dominantType = "double";
  c6_info[37].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_alloc.m";
  c6_info[37].fileLength = 2151U;
  c6_info[37].fileTime1 = 1179464470U;
  c6_info[37].fileTime2 = 0U;
  c6_info[38].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/cast.m";
  c6_info[38].name = "double";
  c6_info[38].dominantType = "double";
  c6_info[38].resolved = "[B]double";
  c6_info[38].fileLength = 0U;
  c6_info[38].fileTime1 = 0U;
  c6_info[38].fileTime2 = 0U;
  c6_info[39].context = "";
  c6_info[39].name = "plus";
  c6_info[39].dominantType = "double";
  c6_info[39].resolved = "[B]plus";
  c6_info[39].fileLength = 0U;
  c6_info[39].fileTime1 = 0U;
  c6_info[39].fileTime2 = 0U;
  c6_info[40].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c6_info[40].name = "true";
  c6_info[40].dominantType = "";
  c6_info[40].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/true.m";
  c6_info[40].fileLength = 625U;
  c6_info[40].fileTime1 = 1163970786U;
  c6_info[40].fileTime2 = 0U;
  c6_info[41].context = "";
  c6_info[41].name = "sqrt";
  c6_info[41].dominantType = "double";
  c6_info[41].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/sqrt.m";
  c6_info[41].fileLength = 1276U;
  c6_info[41].fileTime1 = 1177099708U;
  c6_info[41].fileTime2 = 0U;
  c6_info[42].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/rdivide.m";
  c6_info[42].name = "isreal";
  c6_info[42].dominantType = "double";
  c6_info[42].resolved = "[B]isreal";
  c6_info[42].fileLength = 0U;
  c6_info[42].fileTime1 = 0U;
  c6_info[42].fileTime2 = 0U;
  c6_info[43].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/rdivide.m";
  c6_info[43].name = "isinteger";
  c6_info[43].dominantType = "double";
  c6_info[43].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isinteger.m";
  c6_info[43].fileLength = 254U;
  c6_info[43].fileTime1 = 1160446620U;
  c6_info[43].fileTime2 = 0U;
  c6_info[44].context = "";
  c6_info[44].name = "abs";
  c6_info[44].dominantType = "double";
  c6_info[44].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elfun/abs.m";
  c6_info[44].fileLength = 1031U;
  c6_info[44].fileTime1 = 1163970702U;
  c6_info[44].fileTime2 = 0U;
  c6_info[45].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c6_info[45].name = "eml_is_integer_class";
  c6_info[45].dominantType = "char";
  c6_info[45].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_is_integer_class.m";
  c6_info[45].fileLength = 462U;
  c6_info[45].fileTime1 = 1160446744U;
  c6_info[45].fileTime2 = 0U;
  c6_info[46].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mrdivide.m";
  c6_info[46].name = "isscalar";
  c6_info[46].dominantType = "double";
  c6_info[46].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isscalar.m";
  c6_info[46].fileLength = 243U;
  c6_info[46].fileTime1 = 1160446704U;
  c6_info[46].fileTime2 = 0U;
  c6_info[47].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mrdivide.m";
  c6_info[47].name = "eml_assert";
  c6_info[47].dominantType = "char";
  c6_info[47].resolved = "[B]eml_assert";
  c6_info[47].fileLength = 0U;
  c6_info[47].fileTime1 = 0U;
  c6_info[47].fileTime2 = 0U;
  c6_info[48].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/ops/mpower.m";
  c6_info[48].name = "ndims";
  c6_info[48].dominantType = "double";
  c6_info[48].resolved = "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/ndims.m";
  c6_info[48].fileLength = 236U;
  c6_info[48].fileTime1 = 1163970776U;
  c6_info[48].fileTime2 = 0U;
  c6_info[49].context = "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isa.m";
  c6_info[49].name = "strcmp";
  c6_info[49].dominantType = "char";
  c6_info[49].resolved = "[B]strcmp";
  c6_info[49].fileLength = 0U;
  c6_info[49].fileTime1 = 0U;
  c6_info[49].fileTime2 = 0U;
  c6_info[50].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c6_info[50].name = "isfloat";
  c6_info[50].dominantType = "double";
  c6_info[50].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/datatypes/isfloat.m";
  c6_info[50].fileLength = 182U;
  c6_info[50].fileTime1 = 1160446620U;
  c6_info[50].fileTime2 = 0U;
  c6_info[51].context =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/eml/eml_assert_valid_size_arg.m/check_arg";
  c6_info[51].name = "isvector";
  c6_info[51].dominantType = "double";
  c6_info[51].resolved =
    "[I]$matlabroot$/toolbox/eml/lib/matlab/elmat/isvector.m";
  c6_info[51].fileLength = 284U;
  c6_info[51].fileTime1 = 1160446706U;
  c6_info[51].fileTime2 = 0U;
}

static void init_dsm_address_info(SFc6_LMdap_Library_NCSInstanceStruct
 *chartInstance)
{
}

/* SFunction Glue Code */
void sf_c6_LMdap_Library_NCS_get_check_sum(mxArray *plhs[])
{
  ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(1667188957U);
  ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(2976573958U);
  ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(3952657309U);
  ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(2133730560U);
}

mxArray *sf_c6_LMdap_Library_NCS_get_autoinheritance_info(void)
{
  const char *autoinheritanceFields[] =
  {"checksum","inputs","parameters","outputs"};
  mxArray *mxAutoinheritanceInfo =
  mxCreateStructMatrix(1,1,4,autoinheritanceFields);
  {
    mxArray *mxChecksum = mxCreateDoubleMatrix(4,1,mxREAL);
    double *pr = mxGetPr(mxChecksum);
    pr[0] = (double)(2523659703U);
    pr[1] = (double)(3921340509U);
    pr[2] = (double)(3310431906U);
    pr[3] = (double)(967285310U);
    mxSetField(mxAutoinheritanceInfo,0,"checksum",mxChecksum);
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,5,3,dataFields);
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(2);
      pr[1] = (double)(1);
      mxSetField(mxData,0,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,0,"type",mxType);
    }
    mxSetField(mxData,0,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,1,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,1,"type",mxType);
    }
    mxSetField(mxData,1,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,2,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,2,"type",mxType);
    }
    mxSetField(mxData,2,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,3,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,3,"type",mxType);
    }
    mxSetField(mxData,3,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,4,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,4,"type",mxType);
    }
    mxSetField(mxData,4,"complexity",mxCreateDoubleScalar(0));
    mxSetField(mxAutoinheritanceInfo,0,"inputs",mxData);
  }
  {
    mxSetField(mxAutoinheritanceInfo,0,"parameters",mxCreateDoubleMatrix(0,0,mxREAL));
  }
  {
    const char *dataFields[] = {"size","type","complexity"};
    mxArray *mxData = mxCreateStructMatrix(1,6,3,dataFields);
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,0,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,0,"type",mxType);
    }
    mxSetField(mxData,0,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,1,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,1,"type",mxType);
    }
    mxSetField(mxData,1,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,2,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,2,"type",mxType);
    }
    mxSetField(mxData,2,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,3,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,3,"type",mxType);
    }
    mxSetField(mxData,3,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,4,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,4,"type",mxType);
    }
    mxSetField(mxData,4,"complexity",mxCreateDoubleScalar(0));
    {
      mxArray *mxSize = mxCreateDoubleMatrix(1,2,mxREAL);
      double *pr = mxGetPr(mxSize);
      pr[0] = (double)(1);
      pr[1] = (double)(1);
      mxSetField(mxData,5,"size",mxSize);
    }
    {
      const char *typeFields[] = {"base","aliasId","fixpt"};
      mxArray *mxType = mxCreateStructMatrix(1,1,3,typeFields);
      mxSetField(mxType,0,"base",mxCreateDoubleScalar(10));
      mxSetField(mxType,0,"aliasId",mxCreateDoubleScalar(0));
      mxSetField(mxType,0,"fixpt",mxCreateDoubleMatrix(0,0,mxREAL));
      mxSetField(mxData,5,"type",mxType);
    }
    mxSetField(mxData,5,"complexity",mxCreateDoubleScalar(0));
    mxSetField(mxAutoinheritanceInfo,0,"outputs",mxData);
  }
  return(mxAutoinheritanceInfo);
}

static void chart_debug_initialization(SimStruct *S, unsigned int
 fullDebuggerInitialization)
{
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct *) ((ChartInfoStruct
    *)(ssGetUserData(S)))->chartInstance;
  if(ssIsFirstInitCond(S) && fullDebuggerInitialization==1) {
    /* do this only if simulation is starting */
    if(!sim_mode_is_rtw_gen(S)) {
      {
        unsigned int chartAlreadyPresent;
        chartAlreadyPresent =
          sf_debug_initialize_chart(_LMdap_Library_NCSMachineNumber_,
         6,
         1,
         1,
         11,
         0,
         0,
         0,
         0,
         0,
         &(chartInstance->chartNumber),
         &(chartInstance->instanceNumber),
         ssGetPath(S),
         (void *)S);
        if(chartAlreadyPresent==0) {
          /* this is the first instance */
          init_script_number_translation(_LMdap_Library_NCSMachineNumber_,chartInstance->chartNumber);
          sf_debug_set_chart_disable_implicit_casting(_LMdap_Library_NCSMachineNumber_,chartInstance->chartNumber,1);
          sf_debug_set_chart_event_thresholds(_LMdap_Library_NCSMachineNumber_,
           chartInstance->chartNumber,
           0,
           0,
           0);

          {
            unsigned int dimVector[1];
            dimVector[0]= 2;
            _SFD_SET_DATA_PROPS(0,1,1,0,SF_DOUBLE,1,&(dimVector[0]),0,0,0,0.0,1.0,0,"e",0,c6_sf_marshall);
          }
          _SFD_SET_DATA_PROPS(4,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Njets",0,c6_b_sf_marshall);
          _SFD_SET_DATA_PROPS(2,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"DB",0,c6_c_sf_marshall);
          _SFD_SET_DATA_PROPS(1,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"alph",0,c6_d_sf_marshall);
          _SFD_SET_DATA_PROPS(7,1,1,0,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"alphs",0,c6_e_sf_marshall);
          _SFD_SET_DATA_PROPS(8,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Firefct1",0,c6_f_sf_marshall);
          _SFD_SET_DATA_PROPS(3,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Coastfct1",0,c6_g_sf_marshall);
          _SFD_SET_DATA_PROPS(9,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Firefct2",0,c6_h_sf_marshall);
          _SFD_SET_DATA_PROPS(10,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"Coastfct2",0,c6_i_sf_marshall);
          _SFD_SET_DATA_PROPS(5,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"tcalc1",0,c6_j_sf_marshall);
          _SFD_SET_DATA_PROPS(6,2,0,1,SF_DOUBLE,0,NULL,0,0,0,0.0,1.0,0,"tcalc",0,c6_k_sf_marshall);
          _SFD_STATE_INFO(0,0,2);
          _SFD_CH_SUBSTATE_COUNT(0);
          _SFD_CH_SUBSTATE_DECOMP(0);
        }
        _SFD_CV_INIT_CHART(0,0,0,0);
        {
          _SFD_CV_INIT_STATE(0,0,0,0,0,0,NULL,NULL);
        }

        _SFD_CV_INIT_TRANS(0,0,NULL,NULL,0,NULL);

        /* Initialization of EML Model Coverage */
        _SFD_CV_INIT_EML(0,1,0,0,0,0,0,0);
        _SFD_CV_INIT_EML_FCN(0,0,"eML_blk_kernel",0,-1,1664);
        _SFD_TRANS_COV_WTS(0,0,0,1,0);
        if(chartAlreadyPresent==0)
        {
          _SFD_TRANS_COV_MAPS(0,
           0,NULL,NULL,
           0,NULL,NULL,
           1,NULL,NULL,
           0,NULL,NULL);
        }

        {
          real_T (*c6_e)[2];
          real_T *c6_Njets;
          real_T *c6_DB;
          real_T *c6_alph;
          real_T *c6_alphs;
          real_T *c6_Firefct1;
          real_T *c6_Coastfct1;
          real_T *c6_Firefct2;
          real_T *c6_Coastfct2;
          real_T *c6_tcalc1;
          real_T *c6_tcalc;
          c6_Coastfct2 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 4);
          c6_alph = (real_T *)ssGetInputPortSignal(chartInstance->S, 3);
          c6_Firefct1 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 1);
          c6_Coastfct1 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 2);
          c6_Firefct2 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 3);
          c6_Njets = (real_T *)ssGetInputPortSignal(chartInstance->S, 1);
          c6_DB = (real_T *)ssGetInputPortSignal(chartInstance->S, 2);
          c6_tcalc1 = (real_T *)ssGetOutputPortSignal(chartInstance->S, 5);
          c6_alphs = (real_T *)ssGetInputPortSignal(chartInstance->S, 4);
          c6_e = (real_T (*)[2])ssGetInputPortSignal(chartInstance->S, 0);
          c6_tcalc = (real_T *)ssGetOutputPortSignal(chartInstance->S, 6);
          _SFD_SET_DATA_VALUE_PTR(0U, c6_e);
          _SFD_SET_DATA_VALUE_PTR(4U, c6_Njets);
          _SFD_SET_DATA_VALUE_PTR(2U, c6_DB);
          _SFD_SET_DATA_VALUE_PTR(1U, c6_alph);
          _SFD_SET_DATA_VALUE_PTR(7U, c6_alphs);
          _SFD_SET_DATA_VALUE_PTR(8U, c6_Firefct1);
          _SFD_SET_DATA_VALUE_PTR(3U, c6_Coastfct1);
          _SFD_SET_DATA_VALUE_PTR(9U, c6_Firefct2);
          _SFD_SET_DATA_VALUE_PTR(10U, c6_Coastfct2);
          _SFD_SET_DATA_VALUE_PTR(5U, c6_tcalc1);
          _SFD_SET_DATA_VALUE_PTR(6U, c6_tcalc);
        }
      }
    }
  } else {
    sf_debug_reset_current_state_configuration(_LMdap_Library_NCSMachineNumber_,chartInstance->chartNumber,chartInstance->instanceNumber);
  }
}

static void sf_opaque_initialize_c6_LMdap_Library_NCS(void *chartInstanceVar)
{
  chart_debug_initialization(((SFc6_LMdap_Library_NCSInstanceStruct*)
    chartInstanceVar)->S,0);
  initialize_params_c6_LMdap_Library_NCS((SFc6_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
  initialize_c6_LMdap_Library_NCS((SFc6_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
}

static void sf_opaque_enable_c6_LMdap_Library_NCS(void *chartInstanceVar)
{
  enable_c6_LMdap_Library_NCS((SFc6_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
}

static void sf_opaque_disable_c6_LMdap_Library_NCS(void *chartInstanceVar)
{
  disable_c6_LMdap_Library_NCS((SFc6_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
}

static void sf_opaque_gateway_c6_LMdap_Library_NCS(void *chartInstanceVar)
{
  sf_c6_LMdap_Library_NCS((SFc6_LMdap_Library_NCSInstanceStruct*)
   chartInstanceVar);
}

static void sf_opaque_terminate_c6_LMdap_Library_NCS(void *chartInstanceVar)
{
  if(chartInstanceVar!=NULL) {
    SimStruct *S = ((SFc6_LMdap_Library_NCSInstanceStruct*) chartInstanceVar)->S;
    if (sim_mode_is_rtw_gen(S) || sim_mode_is_external(S)) {
      sf_clear_rtw_identifier(S);
    }
    finalize_c6_LMdap_Library_NCS((SFc6_LMdap_Library_NCSInstanceStruct*)
     chartInstanceVar);
    free((void *)chartInstanceVar);
    ssSetUserData(S,NULL);
  }
}

extern unsigned int sf_machine_global_initializer_called(void);
static void mdlProcessParameters_c6_LMdap_Library_NCS(SimStruct *S)
{
  int i;
  for(i=0;i<ssGetNumRunTimeParams(S);i++) {
    if(ssGetSFcnParamTunable(S,i)) {
      ssUpdateDlgParamAsRunTimeParam(S,i);
    }
  }
  if(sf_machine_global_initializer_called()) {
    initialize_params_c6_LMdap_Library_NCS((SFc6_LMdap_Library_NCSInstanceStruct*)(((ChartInfoStruct
        *)ssGetUserData(S))->chartInstance));
  }
}

static void mdlSetWorkWidths_c6_LMdap_Library_NCS(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S) || sim_mode_is_external(S)) {
    int_T chartIsInlinable =
      (int_T)sf_is_chart_inlinable("LMdap_Library_NCS",6);
    ssSetStateflowIsInlinable(S,chartIsInlinable);
    ssSetEnableFcnIsTrivial(S,1);
    ssSetDisableFcnIsTrivial(S,1);
    ssSetNotMultipleInlinable(S,sf_rtw_info_uint_prop("LMdap_Library_NCS",6,"gatewayCannotBeInlinedMultipleTimes"));
    if(chartIsInlinable) {
      ssSetInputPortOptimOpts(S, 0, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 1, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 2, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 3, SS_REUSABLE_AND_LOCAL);
      ssSetInputPortOptimOpts(S, 4, SS_REUSABLE_AND_LOCAL);
      sf_mark_chart_expressionable_inputs(S,"LMdap_Library_NCS",6,5);
      sf_mark_chart_reusable_outputs(S,"LMdap_Library_NCS",6,6);
    }
    sf_set_rtw_dwork_info(S,"LMdap_Library_NCS",6);
    ssSetHasSubFunctions(S,!(chartIsInlinable));
    ssSetOptions(S,ssGetOptions(S)|SS_OPTION_WORKS_WITH_CODE_REUSE);
  }

  ssSetChecksum0(S,(2293675417U));
  ssSetChecksum1(S,(1864493479U));
  ssSetChecksum2(S,(4045311276U));
  ssSetChecksum3(S,(1138802798U));

  ssSetmdlDerivatives(S, NULL);

  ssSetExplicitFCSSCtrl(S,1);
}

static void mdlRTW_c6_LMdap_Library_NCS(SimStruct *S)
{
  if(sim_mode_is_rtw_gen(S)) {
    sf_write_symbol_mapping(S, "LMdap_Library_NCS", 6);
    ssWriteRTWStrParam(S, "StateflowChartType", "Embedded MATLAB");
  }
}

static void mdlStart_c6_LMdap_Library_NCS(SimStruct *S)
{
  SFc6_LMdap_Library_NCSInstanceStruct *chartInstance;
  chartInstance = (SFc6_LMdap_Library_NCSInstanceStruct
    *)malloc(sizeof(SFc6_LMdap_Library_NCSInstanceStruct));
  if(chartInstance==NULL) {
    sf_mex_error_message("Could not allocate memory for chart instance.");
  }
  chartInstance->chartInfo.chartInstance = chartInstance;
  chartInstance->chartInfo.isEMLChart = 1;
  chartInstance->chartInfo.chartInitialized = 0;
  chartInstance->chartInfo.sFunctionGateway =
    sf_opaque_gateway_c6_LMdap_Library_NCS;
  chartInstance->chartInfo.initializeChart =
    sf_opaque_initialize_c6_LMdap_Library_NCS;
  chartInstance->chartInfo.terminateChart =
    sf_opaque_terminate_c6_LMdap_Library_NCS;
  chartInstance->chartInfo.enableChart = sf_opaque_enable_c6_LMdap_Library_NCS;
  chartInstance->chartInfo.disableChart = sf_opaque_disable_c6_LMdap_Library_NCS;
  chartInstance->chartInfo.zeroCrossings = NULL;
  chartInstance->chartInfo.outputs = NULL;
  chartInstance->chartInfo.derivatives = NULL;
  chartInstance->chartInfo.mdlRTW = mdlRTW_c6_LMdap_Library_NCS;
  chartInstance->chartInfo.mdlStart = mdlStart_c6_LMdap_Library_NCS;
  chartInstance->chartInfo.mdlSetWorkWidths =
    mdlSetWorkWidths_c6_LMdap_Library_NCS;
  chartInstance->chartInfo.extModeExec = NULL;
  chartInstance->chartInfo.restoreLastMajorStepConfiguration = NULL;
  chartInstance->chartInfo.restoreBeforeLastMajorStepConfiguration = NULL;
  chartInstance->chartInfo.storeCurrentConfiguration = NULL;
  chartInstance->S = S;
  ssSetUserData(S,(void *)(&(chartInstance->chartInfo))); /* register the chart instance with simstruct */

  if(!sim_mode_is_rtw_gen(S)) {
    init_dsm_address_info(chartInstance);
  }
  chart_debug_initialization(S,1);
}

void c6_LMdap_Library_NCS_method_dispatcher(SimStruct *S, int_T method, void
 *data)
{
  switch (method) {
   case SS_CALL_MDL_START:
    mdlStart_c6_LMdap_Library_NCS(S);
    break;
   case SS_CALL_MDL_SET_WORK_WIDTHS:
    mdlSetWorkWidths_c6_LMdap_Library_NCS(S);
    break;
   case SS_CALL_MDL_PROCESS_PARAMETERS:
    mdlProcessParameters_c6_LMdap_Library_NCS(S);
    break;
   default:
    /* Unhandled method */
    sf_mex_error_message("Stateflow Internal Error:\n"
     "Error calling c6_LMdap_Library_NCS_method_dispatcher.\n"
     "Can't handle method %d.\n", method);
    break;
  }
}

