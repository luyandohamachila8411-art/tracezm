import React, { useEffect } from 'react';
import { NavigationContainer } from '@react-navigation/native';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { StatusBar } from 'expo-status-bar';
import { AuthProvider } from './src/providers/AuthProvider';
import { BatchProvider } from './src/providers/BatchProvider';
import { ThemeProvider } from './src/providers/ThemeProvider';
import DatabaseHelper from './src/database/databaseHelper';

// Import screens
import RoleSelectionScreen from './src/screens/RoleSelectionScreen';
import FarmerLoginScreen from './src/screens/farmer/FarmerLoginScreen';
import FarmerRegisterScreen from './src/screens/farmer/FarmerRegisterScreen';
import FarmerDashboardScreen from './src/screens/farmer/FarmerDashboardScreen';
import CreateBatchScreen from './src/screens/farmer/CreateBatchScreen';
import BatchListScreen from './src/screens/farmer/BatchListScreen';
import BatchDetailScreen from './src/screens/farmer/BatchDetailScreen';
import LogHandlingScreen from './src/screens/farmer/LogHandlingScreen';
import QRScannerScreen from './src/screens/consumer/QRScannerScreen';
import BatchInfoScreen from './src/screens/consumer/BatchInfoScreen';
import FarmerProfileScreen from './src/screens/farmer/FarmerProfileScreen';

import { colors } from './src/styles/sharedStyles';

export type RootStackParamList = {
  RoleSelection: undefined;
  FarmerLogin: undefined;
  FarmerRegister: undefined;
  FarmerDashboard: undefined;
  CreateBatch: undefined;
  BatchList: undefined;
  BatchDetail: undefined;
  LogHandling: undefined;
  QRScanner: undefined;
  BatchInfo: undefined;
  FarmerProfile: undefined;
};

const Stack = createNativeStackNavigator<RootStackParamList>();

export default function App() {
  useEffect(() => {
    // Initialize database asynchronously after app loads
    const initDatabase = async () => {
      try {
        const db = await DatabaseHelper.getInstance().getDatabase();
        console.log('Database initialized successfully');
      } catch (error) {
        console.error('Failed to initialize database:', error);
      }
    };

    // Delay initialization slightly to ensure native modules are ready
    const timer = setTimeout(() => {
      initDatabase();
    }, 100);

    return () => clearTimeout(timer);
  }, []);

  return (
    <ThemeProvider>
      <AuthProvider>
        <BatchProvider>
          <NavigationContainer>
            <StatusBar style="auto" />
            <Stack.Navigator
              initialRouteName="RoleSelection"
              screenOptions={{
                headerShown: false,
                contentStyle: {
                  backgroundColor: colors.background,
                },
              }}
            >
              <Stack.Screen
                name="RoleSelection"
                component={RoleSelectionScreen}
              />
              <Stack.Screen name="FarmerLogin" component={FarmerLoginScreen} />
              <Stack.Screen name="FarmerRegister" component={FarmerRegisterScreen} />
              <Stack.Screen name="FarmerDashboard" component={FarmerDashboardScreen} />
              <Stack.Screen name="CreateBatch" component={CreateBatchScreen} />
              <Stack.Screen name="BatchList" component={BatchListScreen} />
              <Stack.Screen name="BatchDetail" component={BatchDetailScreen} />
              <Stack.Screen name="LogHandling" component={LogHandlingScreen} />
              <Stack.Screen name="QRScanner" component={QRScannerScreen} />
              <Stack.Screen name="BatchInfo" component={BatchInfoScreen} />
              <Stack.Screen name="FarmerProfile" component={FarmerProfileScreen} />
            </Stack.Navigator>
          </NavigationContainer>
        </BatchProvider>
      </AuthProvider>
    </ThemeProvider>
  );
}

