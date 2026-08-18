/*
 * calculateTA.c - MEX function to compute True Anomaly
 *
 * Usage: ta = calculateTA(r, v)
 *   Returns true anomaly in degrees
 */

#include "mex.h"
#include <math.h>

#define MU 398600.4418
#define PI 3.14159265358979323846

double dot3(double *a, double *b) {
    return a[0]*b[0] + a[1]*b[1] + a[2]*b[2];
}

double norm3(double *a) {
    return sqrt(a[0]*a[0] + a[1]*a[1] + a[2]*a[2]);
}

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double *r, *v;
    double r_mag, v_mag, rdotv;
    double e_vec[3], e_mag, ta;
    int i;

    if (nrhs != 2)
        mexErrMsgIdAndTxt("TA:nrhs", "Two inputs required: r, v");

    r = mxGetDoubles(prhs[0]);
    v = mxGetDoubles(prhs[1]);

    r_mag = norm3(r);
    v_mag = norm3(v);
    rdotv = dot3(r, v);

    /* Eccentricity vector */
    for (i = 0; i < 3; i++)
        e_vec[i] = (v_mag*v_mag/MU - 1.0/r_mag)*r[i] - rdotv/MU * v[i];
    e_mag = norm3(e_vec);

    /* True anomaly */
    if (e_mag > 1e-10) {
        ta = acos(dot3(e_vec, r) / (e_mag * r_mag));
        if (rdotv < 0) ta = 2*PI - ta;
    } else {
        ta = 0;
    }

    plhs[0] = mxCreateDoubleScalar(ta * 180.0 / PI);
}
