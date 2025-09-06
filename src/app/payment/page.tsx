"use client";

import React from 'react';
import { AppLayout } from '@/components/layout/AppLayout';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';

export default function PaymentPage() {
  return (
    <AppLayout pageTitle="Payment Processing">
      <div className="container mx-auto p-6">
        <Card>
          <CardHeader>
            <CardTitle>Payment System</CardTitle>
          </CardHeader>
          <CardContent>
            <p>Payment processing system is currently under maintenance.</p>
            <p>This page will be restored with full functionality soon.</p>
          </CardContent>
        </Card>
      </div>
    </AppLayout>
  );
}