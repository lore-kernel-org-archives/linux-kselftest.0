Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194860;
	b=TCmEsQqn1sSPbIDog3uatSqdRvyhEa6ftJOtaFVzjlBdrfpBp8dbvdCof9w5MWcapfDL
	 MmYhFuwOH/qvFJgoLXw6C1tIW3GbM92fQXcg/h28uF3IaDKOF1j/knR6ROzLWHUkT8QlO
	 IRIuElrjUAXYp9qsBE0cASx3cGJNwzJGKDwCJN+opTBb3axIIAokYXDcvNaNGEofkzXdS
	 m5H5UVJb2slsHSUARjuPsT+DEKbqjTPOMv6trvI3MJVk75q6kv/Uh9aGgg+ydgYy3yzlG
	 GW3nR/HfBh2lQfwdkvZJzvKBiofZYAMkCjLNOAFlLjMIEisyekVjx06VmFzcxoSBx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
	b=BCDAP1xuB5g7lZQ5LnnOhiIHxoNTKsb95Gzlal812hb/XM1VPo3r8lEsX5UD42SdDANl
	 BVlqCzf1liXXcxBtHZvzIpu3+uLBQLSfCnWW53GXrbm2vm89flVWyMVliQ7jghUwDLBQg
	 DzkXHImKsGiJOANL330Jo33DpdRlR1ovozAc4R4qVLTcsurID3i4pcXwbUkHCWYUGvS4C
	 MP9JLjvwQmL3TgfQcQZjbcQNj7XYqwi9CbSWkCtTsEfjDL5X7yywJ4DkdHveffCzA7jCF
	 kHng60CMhyWnbKRmVI2GFwRBJChT9GEIPQiszo+rOjpAEelrxwEz7CQg9dzWtLoijMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hcysKljs;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9170606A329
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9170606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hcysKljs
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso13153177eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194859; x=1796799659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
        b=hcysKljsHn7ZikQMH4BM1FRW1342P8rx++FyOAxO466TlaUiVlYE0hxV6dK1r/LQj9
         XvdOYOhm2bcNGRUniuEz3IuMvoMnm1mQs/qY/4BrcJfXygg6PYUaRwEwisQ+m/E2jDOm
         psZqZb5h1LTr9sxaCk2FbwkSJbk4k8GctrjiQaxxrVR/2BHT+l+G1OXk5Ju2IkvwI/nP
         wv1PzLptsH/6zVUQNRDc7XnxWNIzmvVOIYhxS9nMexP2EWghkvaTYO44UV5tAgiTfsnd
         ctnvfHfXFnLlN/OPKyLfFoQGhqWjzu1hI+nOHK4jV1dJPQ4Q21EI0PCPqig2R2kFwpbG
         qOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194859; x=1796799659;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
        b=RckgTy9sWkwWr2Yv71oYFy7xXri1cPx/0r6a3BkmvSlPNbEYw5/gYHnXfCHJ/YuIQD
         2lSwDjGLqyRslmyngRvsVNmn6DvnrVKs30ENeReKLhLWfoc/UiW7Xk/Nvn8mo6UHisbT
         oSoa1QgNKQFXZwHjZtMDEKwvgN83UiCgL9srQs1FEsDsSBxy/kLqVv246AyXm0e1OHfQ
         htkdOQeFqkNrjSzR0BMA75Qmq0o6Z/iT2osCVKO6/FfOkm139jbGFjNgk4UsujZBuBYR
         nYJId1B9veCLakcJOdcDE4mY30YABMuKsTzBUZRHehQk3h6YmlUvelbSTCOAc1psxo87
         gEBg==
X-Forwarded-Encrypted: i=1; AL+hErEPmkWP3wgVjShVflENkYBDmXpy+4VrtGg1JiN8rea6W3VyZzKi2c5MwrdoD23u+U1Y2KcusmW45WiAx32io0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uvjhalcdbeL2Q0JFZHpFRVMXoip6W0iSS9aZj3PFbD2I9Wwu1
	e0sSphwzBJxR568tqUmiJDd3X2W4nCN2qTb61JOdNmOb/OME89EA7dE1XdFf2QPmla8=
X-Gm-Gg: AZFdTZfL6MPXtgoRf7DFShZ++1lW1pN+PL1e5Rsts0F9Fv291PJtSm+UpO+LxX5Degr
	O6G3RVP53jjpUG+KIxX3OnOB8Q0guKu+k5+NwLA/Q/PY7wlQwvG1T5GKGY+ZRGIDihPDYS0hVQJ
	bJ8k5VTS5mYoCWIj/7Vf19bIv67TdmW59JCvDJbyOVloYuzfHHCrRhuVdBooQrLP7VD+gccTQxz
	VsshMURBPHEVsWvnCd89u9VmcmLk8ECYGQ9x5Da/SQAx0ngQI5opw/TnQWRH/YWbZn17iLRbg3L
	kKjr6gAXyVBumf5UTF1G675GizJFedxOcAnVMsaPUN5iEczoMbOwTG4FYJ+3tiyskLXMObxbj/8
	4Sgs27hlAFjg5NY1aJvY0SWGdyfmzsjbwAEo1ULcVOCtJum1wwVtOQu09g2kMHLiQ4BudagreiP
	tnJqEUUiIap8EblFv1nqIw42+0JyOcHN0DdeEusVa6O1tYbNGXohFh5pPIdcPoNygEhmolLi4zr
	4BAEMNJv4mDzoeTAsDdKKx2gt87YcPun7OzfAozDO+HyMz+QJTZ+rbnxYxOgY0poJO+pERrBcvH
	VhynydXx1CzOaurr46Q2Qf7yYp3tRcethN1pfieM9Z8VL7Wg/nNwfTwQyL/npx82O3cvqCwo3y+
	SQqktKA==
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr29731971eec.5.1796194858550;
        Tue, 01 Dec 2026 23:00:58 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.00.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:00:58 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 01/10] riscv: add SBI SSE extension definitions
Date: Wed,  2 Dec 2026 15:00:05 +0800
Message-ID: <20261202070003.42491-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Clément Léger <cleger@rivosinc.com>

Add definitions for the SBI Supervisor Software Events extension [1].
This extension enables the SBI to inject events into supervisor software
much like ARM SDEI.

[1] https://lists.riscv.org/g/tech-prs/message/515

Signed-off-by: Clément Léger <cleger@rivosinc.com>
Co-developed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Co-developed-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/include/asm/sbi.h | 63 ++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/riscv/include/asm/sbi.h b/arch/riscv/include/asm/sbi.h
index fd6266a7b339..eb22d79cea61 100644
--- a/arch/riscv/include/asm/sbi.h
+++ b/arch/riscv/include/asm/sbi.h
@@ -40,6 +40,7 @@ enum sbi_ext_id {
 	SBI_EXT_FWFT = 0x46574654,
 	SBI_EXT_MPXY = 0x4D505859,
 	SBI_EXT_DBTR = 0x44425452,
+	SBI_EXT_SSE = 0x535345,
 
 	/* Experimentals extensions must lie within this range */
 	SBI_EXT_EXPERIMENTAL_START = 0x08000000,
@@ -508,6 +509,68 @@ enum sbi_mpxy_rpmi_attribute_id {
 #define SBI_MPXY_CHAN_CAP_SEND_WITHOUT_RESP	BIT(4)
 #define SBI_MPXY_CHAN_CAP_GET_NOTIFICATIONS	BIT(5)
 
+enum sbi_ext_sse_fid {
+	SBI_SSE_EVENT_ATTR_READ = 0,
+	SBI_SSE_EVENT_ATTR_WRITE,
+	SBI_SSE_EVENT_REGISTER,
+	SBI_SSE_EVENT_UNREGISTER,
+	SBI_SSE_EVENT_ENABLE,
+	SBI_SSE_EVENT_DISABLE,
+	SBI_SSE_EVENT_COMPLETE,
+	SBI_SSE_EVENT_INJECT,
+	SBI_SSE_HART_UNMASK,
+	SBI_SSE_HART_MASK,
+};
+
+enum sbi_sse_state {
+	SBI_SSE_STATE_UNUSED     = 0,
+	SBI_SSE_STATE_REGISTERED = 1,
+	SBI_SSE_STATE_ENABLED    = 2,
+	SBI_SSE_STATE_RUNNING    = 3,
+};
+
+/* SBI SSE Event Attributes. */
+enum sbi_sse_attr_id {
+	SBI_SSE_ATTR_STATUS		= 0x00000000,
+	SBI_SSE_ATTR_PRIO		= 0x00000001,
+	SBI_SSE_ATTR_CONFIG		= 0x00000002,
+	SBI_SSE_ATTR_PREFERRED_HART	= 0x00000003,
+	SBI_SSE_ATTR_ENTRY_PC		= 0x00000004,
+	SBI_SSE_ATTR_ENTRY_ARG		= 0x00000005,
+	SBI_SSE_ATTR_INTERRUPTED_SEPC	= 0x00000006,
+	SBI_SSE_ATTR_INTERRUPTED_FLAGS	= 0x00000007,
+	SBI_SSE_ATTR_INTERRUPTED_A6	= 0x00000008,
+	SBI_SSE_ATTR_INTERRUPTED_A7	= 0x00000009,
+
+	SBI_SSE_ATTR_MAX		= 0x0000000A
+};
+
+#define SBI_SSE_ATTR_STATUS_STATE_OFFSET	0
+#define SBI_SSE_ATTR_STATUS_STATE_MASK		0x3
+#define SBI_SSE_ATTR_STATUS_PENDING_OFFSET	2
+#define SBI_SSE_ATTR_STATUS_INJECT_OFFSET	3
+
+#define SBI_SSE_ATTR_CONFIG_ONESHOT	BIT(0)
+
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPP	BIT(0)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPIE	BIT(1)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_HSTATUS_SPV	BIT(2)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_HSTATUS_SPVP	BIT(3)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPELP	BIT(4)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SDT	BIT(5)
+
+#define SBI_SSE_EVENT_LOCAL_HIGH_PRIO_RAS	0x00000000
+#define SBI_SSE_EVENT_LOCAL_DOUBLE_TRAP		0x00000001
+#define SBI_SSE_EVENT_GLOBAL_HIGH_PRIO_RAS	0x00008000
+#define SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW	0x00010000
+#define SBI_SSE_EVENT_LOCAL_LOW_PRIO_RAS	0x00100000
+#define SBI_SSE_EVENT_GLOBAL_LOW_PRIO_RAS	0x00108000
+#define SBI_SSE_EVENT_LOCAL_SOFTWARE_INJECTED	0xffff0000
+#define SBI_SSE_EVENT_GLOBAL_SOFTWARE_INJECTED	0xffff8000
+
+#define SBI_SSE_EVENT_PLATFORM		BIT(14)
+#define SBI_SSE_EVENT_GLOBAL		BIT(15)
+
 /* SBI debug triggers function IDs */
 enum sbi_ext_dbtr_fid {
 	SBI_EXT_DBTR_NUM_TRIGGERS = 0,
-- 
2.50.1 (Apple Git-155)

