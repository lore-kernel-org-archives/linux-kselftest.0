Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551575;
	b=N95Miceiqp49XnVuMkxLsKBFAZHvG99Guve5UAntbidkV6pcEThUlLfEMdFw4bGNj13g
	 NBmZ1es6SIcT+JFqtDrcCaxTPcezGgXwui4TrvKRX9qS9IHO1K+hCGRrGE5hu98vPnajL
	 BnnCDg1RsJzCLFVnE0KBJqGl7lYwIm1huAzPTru5AkXOj4ptEm5ZVH/Lu8B5ZZJf5C6Mj
	 NXraXv5PebumXetpo6WwaKGMExg259SBLfAdfBBi8efOX1UCKan+RCArxGVvcem43fIbh
	 xoVKh5dGPeJUlqZbJFeZbQE4v7aJW3akozt71edlwMUdah6Exg+DL0XBEItE706n9Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cqB8HVkeIxders/7fBba4y1Z1POD6ik3Tz4Pv9OfSlU=;
	b=wvbe/RDb0GaG9xrGq69MEQlGjnq/VZkoJrgRFpRKlWygYVI0lWzdhbpiZPhYhtnUaQ3C
	 9hwbDizzJ4q4DhfmHiiFRyRw4IBKBbSuX4J2VOQtmm73MmXeTIGKVRoL4dln1D01zOZdW
	 Rd3SVzWMOGQRtUyqGvPV3g6rJDp5iQnaotpnuQe3hSN6npoFzVP8tXltD2WfWPyqpUsp3
	 jE08OyZaB8OY7x2KAMN6/yTmBH91YaGRKV69JLPouBaERPI+4RsA/1hVtzvXKm+ar1Uli
	 6Sg6qKpiCmKuMgPO6bYaCB1PASnWgIz0vCC5Gcd1FoxakBHwJlupMxd5YB3ifvtp2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dRSEsEnM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2Uz8RNP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F257606A330
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 10:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F257606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dRSEsEnM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2Uz8RNP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aEl4600654
	for <linux-kselftest@vger.kernel.org>; Sun, 6 Dec 2026 10:06:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cqB8HVkeIxders/7fBba4y1Z1POD6ik3Tz4Pv9OfSlU=; b=dRSEsEnM0tkxP8h3
	NRyEe4Jpi45Dh4XYO1oPER5R27g50Ery9oMAfdjuj6H/E1vkwAQfuMcooTjln0z7
	Y9uZ4OjNT/y5tH8pZiQVcBBfPVX5xjt2Vmc0cK2Op6mlZqx2M00PhWgCSRxI2v6J
	2lYURZ55Ktu5Cdbn/Bj6qjTKL056W1qWvTJ91uNUoaic+xYsYoZkHIkZdN0+yRIO
	KZjaMv80ngQOBUf2CcP9HcZpiSBlbh4f3GycC52oz/52FFcP+xhbTo65URVaR6x7
	iI0GGqru1tR6w2rvbJBX58OfBw56CldkdSFMukx1oniXeZJmMOTbSQmfNGEBtWuN
	dTdWKA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwubde-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:06:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so1283141eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 02:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551573; x=1797156373; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqB8HVkeIxders/7fBba4y1Z1POD6ik3Tz4Pv9OfSlU=;
        b=I2Uz8RNPi33QSdFydpiP/lLpINoymijDHWzZjOloYDO+7UyHdJon8beZEsGQWzEVlm
         jQiH6aORKkGBnCroZ6EetjeJOnf28wMMNa4HVvfsH2F+vvoIhfGMbZXq/36htWA0IrXL
         NZqT8GHxwtuoV7Pm11oV71Wu/VuOdAmxJoK42Y58cqtmW7h+Hfk9UUKyevLQoVehEFmT
         d/gZB663/59KZOx5Dhuzid66N/PDCMao8nBLKJgybhlhajYssahyGpSQOsI7dVLuUWes
         FZcYHKWqk0+A9X7lgVYhaOoSbGSQLJPyCTBUcwuS6S2qhyH789dXIG6zL+PJFQG1DjoO
         u9Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551573; x=1797156373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cqB8HVkeIxders/7fBba4y1Z1POD6ik3Tz4Pv9OfSlU=;
        b=w7a8bNe/xlzX8wWfJty1ifhxf+EnrYRx1tHYNlEUozO8LCUU4zpqeaROPI2CiaQagW
         kzWsfNOCJ52SSpC8UGxF1SkrH+up4HE464zuvJDNFfwTOZx5NA/PRe7b902opa3VV7zf
         Ch4tuZTdgMcE+LSkI6TCaK90uIsrreaNBMhn9bz9i95qfgN/DheKubHE3j6raYSylY5W
         bn/CfU+Zo1TY/l2C7tEhsHY/BYgCXvASI7DSAtTyhI27jUtBx7i5CP4BrTHHJ4VaYl0C
         Lzj/B4ay/rMAGWmyPYXuWtOInliA5hbfQwX0vQPlDHUYtQ/+WeKiaCtLZ0W/N2XXI3Hg
         xvDg==
X-Gm-Message-State: AB4q+uHCF+QjYMM37RykGX7EoC0A6YKUVuGbP+xlP6z35Ub/ZVWd7kyD
	rw0tszobPqIeNybiaemI7WCsTc87xJNdZ6/i4Hhz9M2wyE6yeRaXvso4xOv5AVqolS6VyZ4sF1s
	d0UfzUIH0p6VvFHsxcXUM17uqVj8os7RspAhnCpDsPtU2lHCTBaJDvFK1/Erq88oxPTrcUlg=
X-Gm-Gg: AZFdTZeZNUC//+lxXtc8CKj5ZlpKOh79gCC7bHw5YdMQ09dbwgfoLxJ7Tv8xBR4uZ87
	ICq+BDk5Aq7SSl7N3Hl4YtDIjKnxzL9ym+zt8YKY/Il1P8eAPKJVGqkVFaEAQcyScOe4Vw8+Fvc
	YRuyXZD0asGyuXpLDgQiaSLQpqJU8jrGkuCUc1GW6SdUjmezY4wGlGPDfkvUpq0Faw46aoMcGXq
	G4qtdb12aGPuIj+KYSRrN3f8C3oYrzBasOW5bygbEIFJTgq8608Z/JU6nuVwepFSn9TlvcJdmzR
	XcSpC3YwLnNnn9TTByW2oFGl5eGVo+3Jjst5rw4hT1RHvvOXJeHcNarm+sFVKIE7XF+k+Wqgaf9
	1IiCXSvjJNPSgmj2hruSGI/5LEGjvC9Fmye6h+iiexc18K8SmB3F8hD5E1TWdRA==
X-Received: by 2002:a05:7301:907:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38751fc4a6emr8062685eec.4.1796551572498;
        Sun, 06 Dec 2026 02:06:12 -0800 (PST)
X-Received: by 2002:a05:7301:907:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38751fc4a6emr8062654eec.4.1796551571686;
        Sun, 06 Dec 2026 02:06:11 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:11 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 18:05:45 +0800
Subject: [PATCH 1/3] selftests: riscv: Fix false passes in vector ptrace
 CSR tests
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-1-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=4055;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=/WLEViNwbxqbQhTNX7UTsRvx1HXoFAXgi49rafIjCJ4=;
 b=c1uZCsj3eAF+7dz8KGuXUscuEwMkyKQrKZeT6ICXEk3e1EvsC8VJa0YiQuXN7AyYNDCovvGnh
 UWL+ALnUtGqCFROYlKUfrISLSHO3YKTFmxVamL+LvCHtg1v3r9zwjcT
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-GUID: b4ZLcCvc4ZzUMOsGqaPpnb2rDecgxb25
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX8+LHPrCKMp7u
 NDf1yBY7xJx/K1sL0sGQ/DnMPGc8P2RCarjE50kT+gwwCxvV1zKeF09VzrIC0Z6l7U1XFwvvXBN
 bZ+mi0WOM2s7n8VrPi5BVTZyhS0cN6Q=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b153395 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=PKmtp9Z4w2L_x4BJEHUA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXz4nW8yXDtZ4k
 YEQPqGTOehn+EXnn//3qsBqAQARGpfPPeZEvSwJ0d1UQJ9y89JsuRLghRPcbZ9CQMhgBSJ490xU
 RSKPV05suThA8GZeHYt1lIlOiXJNipvqzdEx9bMz97RXqw/9b3tnho7JaUxVK6wLRcLTo5HT8Xz
 6rALvAxEzAzryy5EYPi5jIYqOOWza16tdbAgkXbKZ5dK2V50x+PnIctTapNX3XlQ3NZTTisSM2T
 nY4v0myJ0U/PtIu6ld6z6EOznaX69Eu44TTU67aCEXN40Qzl0jYwcQkUMJ3s5zIJykWblDSgmif
 Qu0i50lU4srWnLcBoXFG5Lrk6PU3i7SeOm/8jCyesSTTiQ7HD1ZMvK1XgQqjb4i6vJCNbhMa+LU
 aI2Hvin9BnhJtbXCg8P2xBq10Bx77WnIxcDCOrMCxNGK5MWYgBf9VP8gL9hXAXhqwaD8qkjwGmr
 ql/4w9Vl6imQwNK9RBw==
X-Proofpoint-ORIG-GUID: b4ZLcCvc4ZzUMOsGqaPpnb2rDecgxb25
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

The vector CSR test accepts any ptrace stop. If hardware does
not support e32,mf4, the tracee stop with SIGILL before reaching the
ebreak, and the test will report success anyway.

Use e8,mf4, which Zve32x guarantees, to retain fractional LMUL
coverage without probing an optional configuration. Require SIGTRAP
at each expected breakpoint so an unexpected stop fails the test.

Fixes: 849f05ae1ea6 ("selftests: riscv: verify ptrace accepts valid vector csr values")
Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 .../selftests/riscv/vector/validate_v_ptrace.c     | 53 ++++++++++------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
index a388b7963d47..101c84143213 100644
--- a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
+++ b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
@@ -212,6 +212,25 @@ TEST(ptrace_v_early_debug)
 	}
 }
 
+static void continue_to_next_ebreak(struct __test_metadata *_metadata, pid_t pid)
+{
+	struct user_regs_struct regs;
+	struct iovec iov = {
+		.iov_base = &regs,
+		.iov_len = sizeof(regs),
+	};
+	int status;
+
+	ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &iov));
+	regs.pc += 4; /* Skip the uncompressed ebreak. */
+	ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_PRSTATUS, &iov));
+
+	ASSERT_EQ(0, ptrace(PTRACE_CONT, pid, NULL, NULL));
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_TRUE(WIFSTOPPED(status));
+	ASSERT_EQ(SIGTRAP, WSTOPSIG(status));
+}
+
 TEST(ptrace_v_syscall_clobbering)
 {
 	pid_t pid;
@@ -679,15 +698,15 @@ FIXTURE_VARIANT(v_csr_valid)
 	unsigned long spec;
 };
 
-/* valid for VLEN >= 128: LMUL= 1/4, SEW = 32 */
+/* valid for VLEN >= 32: LMUL= 1/4, SEW = 8 */
 FIXTURE_VARIANT_ADD(v_csr_valid, frac_lmul1)
 {
 	.vstart = 0x0,
 	.vl = 0x0,
-	.vtype = 0x16,
+	.vtype = 0x06,
 	.vcsr = 0x0,
 	.vlenb_mul = 0x1,
-	.vlenb_min = 0x10,
+	.vlenb_min = 0x4,
 	.vlenb_max = 0x0,
 	.spec = VECTOR_1_0,
 };
@@ -797,7 +816,6 @@ TEST_F(v_csr_valid, ptrace_v_valid_values)
 			".option pop\n");
 	} else {
 		struct __riscv_v_regset_state *regset_data;
-		struct user_regs_struct regs;
 		size_t regset_size;
 		struct iovec iov;
 		int status;
@@ -817,6 +835,7 @@ TEST_F(v_csr_valid, ptrace_v_valid_values)
 		ASSERT_EQ(0, ptrace(PTRACE_CONT, pid, NULL, NULL));
 		ASSERT_EQ(pid, waitpid(pid, &status, 0));
 		ASSERT_TRUE(WIFSTOPPED(status));
+		ASSERT_EQ(SIGTRAP, WSTOPSIG(status));
 
 		/* read tracee vector csr regs using ptrace GETREGSET */
 
@@ -854,18 +873,7 @@ TEST_F(v_csr_valid, ptrace_v_valid_values)
 
 		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov));
 
-		/* skip 1st ebreak, then resume and wait for the 2nd ebreak */
-
-		iov.iov_base = &regs;
-		iov.iov_len = sizeof(regs);
-
-		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &iov));
-		regs.pc += 4;
-		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_PRSTATUS, &iov));
-
-		ASSERT_EQ(0, ptrace(PTRACE_CONT, pid, NULL, NULL));
-		ASSERT_EQ(pid, waitpid(pid, &status, 0));
-		ASSERT_TRUE(WIFSTOPPED(status));
+		continue_to_next_ebreak(_metadata, pid);
 
 		/* read tracee vector csr regs using ptrace GETREGSET */
 
@@ -882,18 +890,7 @@ TEST_F(v_csr_valid, ptrace_v_valid_values)
 		EXPECT_EQ(regset_data->vl, variant->vl);
 		EXPECT_EQ(regset_data->vlenb, vlenb);
 
-		/* skip 2nd ebreak, then resume and wait for the 3rd ebreak */
-
-		iov.iov_base = &regs;
-		iov.iov_len = sizeof(regs);
-
-		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &iov));
-		regs.pc += 4;
-		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_PRSTATUS, &iov));
-
-		ASSERT_EQ(0, ptrace(PTRACE_CONT, pid, NULL, NULL));
-		ASSERT_EQ(pid, waitpid(pid, &status, 0));
-		ASSERT_TRUE(WIFSTOPPED(status));
+		continue_to_next_ebreak(_metadata, pid);
 
 		/* read tracee vector csr regs using ptrace GETREGSET */
 

-- 
2.56.1

