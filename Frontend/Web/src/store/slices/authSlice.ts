import {
  createAsyncThunk,
  createSlice,
  type PayloadAction,
} from "@reduxjs/toolkit";
import * as authApi from "../../services/authApi";
import type {
  AuthState,
  LoginFormData,
  SignupFormData,
} from "../../types/auth";

const initialState: AuthState = {
  form: {
    displayName: "",
    username: "",
    email: "",
    otp: "",
  },
  otpSent: false,
  loginForm: {
    email: "",
    otp: "",
  },
  loginOtpSent: false,
  loading: false,
  error: null,
  profile: null,
  isAuthenticated: false,
};

export const sendOtp = createAsyncThunk(
  "auth/sendOtp",
  async (email: string, { rejectWithValue }) => {
    try {
      await authApi.sendOtp(email);
      return email;
    } catch (err) {
      return rejectWithValue(
        err instanceof Error ? err.message : "Failed to send OTP",
      );
    }
  },
);

export const sendLoginOtp = createAsyncThunk(
  "auth/sendLoginOtp",
  async (email: string, { rejectWithValue }) => {
    try {
      await authApi.sendOtp(email);
      return email;
    } catch (err) {
      return rejectWithValue(
        err instanceof Error ? err.message : "Failed to send OTP",
      );
    }
  },
);

export const signup = createAsyncThunk(
  "auth/signup",
  async (data: SignupFormData, { rejectWithValue }) => {
    try {
      const response = await authApi.signup(data);
      return response.profile ?? null;
    } catch (err) {
      return rejectWithValue(
        err instanceof Error ? err.message : "Failed to create account",
      );
    }
  },
);

export const login = createAsyncThunk(
  "auth/login",
  async (data: LoginFormData, { rejectWithValue }) => {
    try {
      const response = await authApi.login(data);
      return response.profile ?? null;
    } catch (err) {
      return rejectWithValue(
        err instanceof Error ? err.message : "Failed to log in",
      );
    }
  },
);

type SignupTextField = keyof SignupFormData;

const authSlice = createSlice({
  name: "auth",
  initialState,
  reducers: {
    updateFormField(
      state,
      action: PayloadAction<{ field: SignupTextField; value: string }>,
    ) {
      state.form[action.payload.field] = action.payload.value;
      state.error = null;
    },
    setError(state, action: PayloadAction<string>) {
      state.error = action.payload;
    },
    updateLoginField(
      state,
      action: PayloadAction<{ field: keyof LoginFormData; value: string }>,
    ) {
      state.loginForm[action.payload.field] = action.payload.value;
      state.error = null;
    },
    resetAuthError(state) {
      state.error = null;
    },
    resetAuthForm(state) {
      state.form = initialState.form;
      state.otpSent = false;
      state.error = null;
    },
    resetLoginForm(state) {
      state.loginForm = initialState.loginForm;
      state.loginOtpSent = false;
      state.error = null;
    },
  },
  extraReducers: (builder) => {
    builder
      .addCase(sendOtp.pending, (state) => {
        state.loading = true;
        state.error = null;
      })
      .addCase(sendOtp.fulfilled, (state) => {
        state.loading = false;
        state.otpSent = true;
      })
      .addCase(sendOtp.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload as string;
      })
      .addCase(sendLoginOtp.pending, (state) => {
        state.loading = true;
        state.error = null;
      })
      .addCase(sendLoginOtp.fulfilled, (state) => {
        state.loading = false;
        state.loginOtpSent = true;
      })
      .addCase(sendLoginOtp.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload as string;
      })
      .addCase(signup.pending, (state) => {
        state.loading = true;
        state.error = null;
      })
      .addCase(signup.fulfilled, (state, action) => {
        state.loading = false;
        state.profile = action.payload;
        state.isAuthenticated = true;
      })
      .addCase(signup.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload as string;
      })
      .addCase(login.pending, (state) => {
        state.loading = true;
        state.error = null;
      })
      .addCase(login.fulfilled, (state, action) => {
        state.loading = false;
        state.profile = action.payload;
        state.isAuthenticated = true;
      })
      .addCase(login.rejected, (state, action) => {
        state.loading = false;
        state.error = action.payload as string;
      })
      ;
  },
});

export const {
  updateFormField,
  updateLoginField,
  resetAuthError,
  resetAuthForm,
  resetLoginForm,
  setError,
} = authSlice.actions;
export default authSlice.reducer;
