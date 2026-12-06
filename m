Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551582;
	b=MIneiJqKdfp0RjE2Mwh2QV1DW1RSd1SyzkyJ0NxJDVO6dnSEj8CbaYYzrxvdkLGOrhhY
	 t16gd5nJw0YBKKNpmaJGHsNSO03gG+ygJPzqfAlqWx684xNcLRNcnTduM47Ky7aa/PxY0
	 o06f9BLvfE+ZVJlXzBuEg17EePEfpBs4jeLkkuQ3ZAVxlfaTg3SfepSrz84a49n4ZSWQE
	 O9EAYyVgpI+40xy77E610lnPgvVrfv6QHrxbHF93NAfrSubfjNqQtoCXmvokqV5Lhe4Xz
	 zBdslm9Vd3FgIBR90N01Spfz2qPJGRZPazh1VDQHIew8odwmpJyQEWe825jd6EkdDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=;
	b=X3TvsEHNn2I22EF5hq58y5lobY0gptjeN942iC+YcA4ge2h3bQa8agK4t8901FzeLpWr
	 dcngUCroR9EBFm7Jg9NklsHb+fmVsnJJmKYHzKV1gVflw9sHEkKEy9wh8eHq5cLO4ts3n
	 f1rHtcoNvC3XKiyGV5DGiuz0iIvoDWFz+NUkLWfG/Pv4t34+7EZ8gVpe4ATitNQiVBFtm
	 j8Viuka6aa8cCHHYGdvsi6U/rH5e0cdpRToplI8KfhbkYF4ctXKhKi1VvOeLeIbS2R5DV
	 AMTQTFkWk1x9nuWMUFuXZBkZZtViYBK7oSLp/ZL7KO26kbnWJdSidWvDDmMZ+T80ieA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6wKTYEj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V8t9kbGI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92ADB606A330
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 10:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92ADB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6wKTYEj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V8t9kbGI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66ab3E1476474
	for <linux-kselftest@vger.kernel.org>; Sun, 6 Dec 2026 10:06:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=; b=R6wKTYEjzcnUtA+M
	UYlEbxrjHca7K2Bd3q0joFrx0lQM0I7kj2ICCGZuzzr4RxGdH0gVMhLe6z1QdGIv
	gvQYb4hsRH4loFeJ939oL4cwadBM9pB85nqd2tcR4cBEzhjBsNEumXUngeMrq7k8
	if8EHRoMqX5ybMtiSJxovjo4clOphsbszpi+HuYE0wiCGeSlNoD9T7YSx9afImsE
	1ARquHcF2Rn3Lbv52/R2K9j02ti8u5u+fSRvHzyqhFrcBvzEleyTOjQvlwRGq22B
	pENd/+vNqeCIZzJztiT+GlGBCyrjelHg8anNlr9WPtz78ktVDKIR3fMPueWGXu22
	ulpoug==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr37jf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:06:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso3120097eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 02:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551580; x=1797156380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=;
        b=V8t9kbGI2Iu5MVk5EUPiBTTaqdK7IfSd4PiG5wcmxKku/2mnyCGnKiWsvyKJqqEO7n
         rdb79njXLM2WzBWFa3OqICrgSnRgJXJ7a9k/OJWE6dT36H8uPzA6nJ/CVgGtkb91q3TR
         4FarSkm0W6LtwqyQG17QTmuyKX6r+NK4Y78tZmoSUJ4dTFALBSc5FTxaqs6XHQAT84YG
         bPlqsb3ziSa4LV9eebyhLluwZguDDSHbXNRW3OcTjNv9sp9ELK2nme3LtvPOBTPELY6x
         TfW0+9ZVnmIqmlbTfy2qRfuVGq3edD/Rdu9UK2kz5Hrzr5WP+kLYEnlolCdwymB2p60x
         0WSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551580; x=1797156380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=;
        b=vH8ZRDSkTvJw+6PtAJ5ds5jx/R6fvnLSa5FZTKB8Kp/dfypzyGdAPLi2BC637lMPpK
         AAECzwrdH6qvwXNtOcruMhPCiLyYXylXKrs21oS4cX81shVtxyaZqQOKBQ5UKmUZj+eU
         TXv4IRDP/AVyImyY7yHW1FbB2THUCZ3wA2Uiw5iH85/YyFWjDe/PMAKOLrwCGXybuPkY
         WZirpNU1t7FWoUbzHaIjMqICHqptpTWEirJIh2sjqcA5r3K6sO5NS1YvnZjGIM7eeHiN
         03wf+G14ZtwiBd8Okb9bzziPtT7HhhYQi1JcQ3ME6tiJkE081slY9diaXFb5ib0xz5IO
         YIEw==
X-Gm-Message-State: AB4q+uGudsFq4BIfPp65FB92VOlEIBPJ6YSGeAsHssq0PqNogtSTatK2
	seWWeuBa8dhF9X+rVxkt+pnizvQLQsut+R7k4XdQt5rKHvV8W9GI2vkENk3s/YIgqF8uOO0gaCJ
	Yzxy7PL0GAO1Rggn8UpNHZgtPnhf5FTyt5hkpEdTZVi9HhpDx4CYH2JLAnqNVaGNa9PJStrk=
X-Gm-Gg: AZFdTZed8vpSzBevPt72T7P140iAvdIvxwqB88y2e6VzmM+qZup/yuitcDtWQ7HtjBI
	MGsb7ogadX3yeKS3OJZ8LTiZw4KpS5Nntt7NIc3/48MGDudenqDyOuQqB4GtQsPE9bVbcJg6EDS
	bI7ZBNkm0fqF3RuNvKv1fxMlRb4Mtixh4u0LqfKeUzu+Nw3WGc2wmT4JIeHgIQ7UY5OfmMgDwvM
	CrOhW1MmX1uVdS0EsKv6gQpdjm0ltHV0Scbi3NP7Jst6NNwJzOqjgS/gI2IBWK+vVTY4aziWoHn
	2YlrNj1u6x0i4sTBTG88SMI66vQfMhVu9jmBWxsjYxqopoKelJsQo0I8jjT0H0yKQA50AGKVehI
	3CJsS0oxLZeVxDl0Bv0uUPeF94kll4DGM0wjZrZVnZ9spKz8BY9z5tb+bPESP1w==
X-Received: by 2002:a05:7301:4281:b0:386:d481:8174 with SMTP id 5a478bee46e88-387521d26f6mr7139328eec.36.1796551579430;
        Sun, 06 Dec 2026 02:06:19 -0800 (PST)
X-Received: by 2002:a05:7301:4281:b0:386:d481:8174 with SMTP id 5a478bee46e88-387521d26f6mr7139292eec.36.1796551578469;
        Sun, 06 Dec 2026 02:06:18 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:18 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 18:05:47 +0800
Subject: [PATCH 3/3] selftests: riscv: Check vector ptrace payload and
 header-only writes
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
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-3-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=4438;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=inxRd0N7GcPFuuPRLRTW9SPT95xv6VQjGv//8BlbnXA=;
 b=7lHv9d3UgfsdfLRYCKAaYho2fuBcpST9fH4+exE2N7TrIPf7MNTZFlTpoht6tewF8WvoRLVn1
 EWoXKgUK2RlCDnuxIUpBbgf7Z5/3taeCmr65qZyrt8aPVlQTVtZzo3Z
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-ORIG-GUID: US-l9ZuPj9u_GrNSGAstdmNiD4uEg-IR
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b15339c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=OuPxGcRxucrwOi9zvv8A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX9XyNxpcgNQcN
 loyp+c6seYcDY3RszHVh/yFQd/IhlT9bec45DGm45ohOHfrf/iYtG4dw2/aEkbjFQKWYeJMZVcD
 OwK3Amc+z81ipX7dofCIz29bqKH7t+f3GcsM2TGLeSZscYQnGHWaWhjxcSkVBJDzCAggqXHTtkk
 kOwJ+IjakxaV2yIBqszcpcA73GJjyUPmL5ljavCj4zBvLnnLWrUUCgFB1nbi1wY1N/bNVntsbrH
 +rougmoKpUH4FfQVM0HSbTQxkJAcStpf6Od772bTyFWZjmSGLUfZ7FE6t7jM3ZcE99DkTaJsdF9
 fM/SgRSM9rjty0KxRpFKcRvzhqgQARoosaq5apgiEwpJkB3WlVZLNEwx47+pW84UMpScW/igwbI
 Og1fK/P8nKS9B+WX+LtATTrgD3BcfatPnlOuuSSUIUnJMj62eV8NtpdxABuEz9knicSPpHZiQ8O
 +/jBdo5VpdOyyNFzJ8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXy3wmySi6L5Hv
 dBsaYUg2vsM+RS0F+XOwH3yhjNc+Y+F9GAveXHxqkd3U++oJ/mVoeQcbU6OKOXKBXWgmTwLMQ+U
 KTZc9avmFwxtuUYJ20oDJouBZBojoXY=
X-Proofpoint-GUID: US-l9ZuPj9u_GrNSGAstdmNiD4uEg-IR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

The vstate_ptrace test checks only the first 32-bit element of v31
in the NT_RISCV_VECTOR payload and does not exercise header-only
writes.

Add a test to verify that patterns written to all 32 vector registers
remain intact after tracee resumes. Then invert the userspace payload
and verify that a header-only SETREGSET changes vl without altering the
registers.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 .../selftests/riscv/vector/validate_v_ptrace.c     | 115 +++++++++++++++++++++
 1 file changed, 115 insertions(+)

diff --git a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
index b1703094ff78..5eb493df801f 100644
--- a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
+++ b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
@@ -362,6 +362,121 @@ TEST(ptrace_v_syscall_clobbering)
 	}
 }
 
+TEST(ptrace_v_full_and_header_update)
+{
+	pid_t pid;
+
+	if (!is_vector_supported() && !is_xtheadvector_supported())
+		SKIP(return, "Vector not supported");
+
+	pid = fork();
+	ASSERT_LE(0, pid)
+		TH_LOG("fork: %m");
+
+	if (pid == 0) {
+		unsigned long vl;
+
+		ASSERT_EQ(0, ptrace(PTRACE_TRACEME, 0, NULL, NULL))
+			TH_LOG("PTRACE_TRACEME: %m");
+
+		if (is_xtheadvector_supported()) {
+			/* vsetvli t4, x0, e16, m2, d1 */
+			asm volatile (
+				".4byte		0b00000000010100000111111011010111\n"
+				"mv		%[new_vl], t4\n"
+				: [new_vl] "=r" (vl) : : "t4");
+		} else {
+			asm volatile (
+				".option push\n"
+				".option arch, +zve32x\n"
+				"vsetvli %[new_vl], x0, e16, m2, tu, mu\n"
+				".option pop\n"
+				: [new_vl] "=r"(vl) : : );
+		}
+
+		asm volatile (
+			".option push\n"
+			".option norvc\n"
+			"ebreak\n"
+			"nop\n"
+			"ebreak\n"
+			"nop\n"
+			"ebreak\n"
+			".option pop\n");
+	} else {
+		struct __riscv_v_regset_state *full_data;
+		struct __riscv_v_regset_state *read_data;
+		unsigned long vlenb = get_vr_len();
+		size_t regset_size;
+		size_t payload_size = vlenb * 32;
+		struct iovec iov;
+		int status;
+		size_t reg, byte;
+
+		/* Wait for the 1st ebreak. */
+		ASSERT_EQ(pid, waitpid(pid, &status, 0));
+		ASSERT_TRUE(WIFSTOPPED(status));
+		ASSERT_EQ(SIGTRAP, WSTOPSIG(status));
+
+		regset_size = sizeof(*full_data) + payload_size;
+		full_data = calloc(1, regset_size);
+		read_data = calloc(1, regset_size);
+		ASSERT_NE(NULL, full_data);
+		ASSERT_NE(NULL, read_data);
+
+		iov.iov_base = full_data;
+		iov.iov_len = sizeof(*full_data);
+
+		/* Preserve the tracee's vector configuration for the full write. */
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+		ASSERT_EQ(sizeof(*full_data), iov.iov_len);
+
+		/* Use distinct patterns to detect register swaps. */
+		for (reg = 0; reg < 32; reg++)
+			for (byte = 0; byte < vlenb; byte++)
+				full_data->vreg[reg * vlenb + byte] =
+					(char)(reg + byte * 37 + (byte >> 8));
+
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		continue_to_next_ebreak(_metadata, pid);
+
+		iov.iov_base = read_data;
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		ASSERT_EQ(regset_size, iov.iov_len);
+		ASSERT_EQ(0, memcmp(full_data->vreg, read_data->vreg, payload_size))
+			TH_LOG("Full vector payload did not round-trip");
+
+		/*
+		 * Change vl to verify the header write takes effect. Invert the
+		 * payload beyond iov_len so an unintended copy is detectable.
+		 */
+		ASSERT_NE(1UL, read_data->vl);
+		read_data->vl = 1;
+		for (byte = 0; byte < payload_size; byte++)
+			read_data->vreg[byte] = (char)~(unsigned char)full_data->vreg[byte];
+		iov.iov_len = sizeof(*read_data);
+		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		continue_to_next_ebreak(_metadata, pid);
+
+		iov.iov_base = read_data;
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+		ASSERT_EQ(regset_size, iov.iov_len);
+		EXPECT_EQ(1UL, read_data->vl);
+		EXPECT_EQ(0, memcmp(full_data->vreg, read_data->vreg, payload_size))
+			TH_LOG("Header-only write changed the vector payload");
+
+		free(full_data);
+		free(read_data);
+		ASSERT_EQ(0, kill(pid, SIGKILL));
+	}
+}
+
 FIXTURE(v_csr_invalid)
 {
 };

-- 
2.56.1

