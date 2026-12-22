Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980886;
	b=2hr5l8da8sAeyJIqQztQyoKoa3JsSbWMH4o26dhs3x6muq7zGWhxro7Gn/O+61+q7lzM
	 bGGg8YLFk0NKspYQRlDV1gmudQVu0lqpunt6wAPxn9BlL0Gu9wK++bdz8Y5sOak9WdCmg
	 dJdkxZK2AhRsUi0dRcNMWZER/Tn8sxf+xagkt5o7FKVjT/PrRDUZG46LzWlpKetafH/yH
	 IICwEofvPhF9sm483KN2klOsXsg2kJCOQyGUe17fS0QqUOZq6VMmqsN17EBEQc/63u5Wb
	 klwH825RiTWHYmhtXpZLVSh+6O4VfQDkWOVyVGtmxhAoQx8PKyVeqp5VT6gEC/QaGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ia8HcYbL9oY008t3i1XlrHqoNa3nOaEddL9aboCCPgM=;
	b=I3qacULWqBcW5qDB+QZzRWQdH5vBEVtezhqjGUYh88EIKW5qGOCp9JrOU4Ej955MhLQj
	 0h1RAX4HkDu2Plhx8ouoyQ3F0EKIdgeYVdJwr2oB5y6EWVGVD2dDLj11ffx2R3tN9dlt9
	 69UHJodjxeLU8AlYaCsjFIoFzE9sLjMf8LceLl265CBAcJ4iqBnL3HAv7IIKRO1oCTce7
	 AgdAl/7775/wuHKFvdx8HNimN/5EtI/v/3PNP51LnfyxaUGahDjaJibhlWqe7G3aptf87
	 8uQYDMzbR+DMmV9MW5Zl4X8KuF5997upeaildM/jOA7aoPq2U2SdvlU8hovl8ASk8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4CIL7J0;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CF8606A33D
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 23:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CF8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4CIL7J0
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7763c26e0so4775635ad.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 15:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980886; x=1798585686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ia8HcYbL9oY008t3i1XlrHqoNa3nOaEddL9aboCCPgM=;
        b=O4CIL7J0gNBizxtkegaW4WCEEZ3pabKQfpr+AEhbKl980GToZV3c7R/dme31BrHYR6
         YfoGUSvQ1FNl3LsL9ol4bX124AzbQlIl0qLVeiigOamdpaOj01jy74EUv+gKAaSPFhG7
         V7K3z2Mqei//UvbGvVN3F7KzfVvuLUMLYk2tXvZpCMNrwiWJ56ZCGwsrmdPWqM/fgE5D
         9SZCIe+rYxTbGva7NQLBxo8tDTNkg5fMlY7mTtPa4akxPtSS39xA/yY0TS3nmvrw2EWb
         yQ8/u6QUMAUMpY0hZc/9ViIk2xj+o6ZkZa618phiyUezsDcVCCd73FIOy03NA+y9R0SB
         Bqew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980886; x=1798585686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ia8HcYbL9oY008t3i1XlrHqoNa3nOaEddL9aboCCPgM=;
        b=Tpm6wd49b1zw9AtKJ0xi+zd4SG8FERCXWDYQmiRjShUzLul5QlmGzdtOHeMa6FY2jM
         U8rgaUwFsOoAwWpLFKRy+ehI6EZ+swBv4JBy0Crhhk/WEXlv8sf3EOP4QMEStV4EPMDe
         2vmZjVVXJm8Lr1ndN/A8ev0hHLKS3pQi6KXLIFencxBqNRrqdYhYlRUJhecK1kfL+bYI
         WcYpxjhT8WrgZdBU1SQTv/san6IELz8G9/yFEWuOgLafvjwSuHXGiDqti9l2cNf55dT9
         zIdaSGkFVhRFDR/iNnaatGqFE9EnZPUl7KIir6VQbEUSQlSO/sXOFpkClzZ0asZ76tDx
         A5Gg==
X-Forwarded-Encrypted: i=1; AL+hErGcNuNefuXIf9b7rLGUUShhVqKKrjMxt1r1rJnyCALLyyfn1gj36TapVNmtjOWby/u/dBwywbsIJyHl3DdTrw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCTtFh5aPDuOH9mg7hsJC2TwODKeA0be5vX02l4knXc/hHRuSX
	8yFTTuwLxFVMlRN4y/6oeFFdT67k0A92x/ex3sRB2V/0YK/Ku9pjntfW
X-Gm-Gg: AZFdTZfTSxrTdnFzaYf6b0ASVsZMucjm+uXBBznwKUyhwO6nFMeJLTHzhccDmFI6RNt
	GPFPR1u7ccJg+IsNzhLStyyVXd3JPFrAkiMazqg6Euj9o6XsNTJjGMBrD7uqOHEIuhqzhG7jL0q
	PkZIrW0mpWVHdNYPCdpDelRytEeCPALx9FOuDr2rrTUu9qmaq6nnAefc3Do9K+tfR+B4jY4Y1I4
	XrbLmNI3HnEn+beXoIUzhT+XoarlTWxEjWmIdkhtIldlZy37YWByylcYUqKSiE3IQsZ3WefUn3T
	V2x4wYGrins7jiUUsDYCdvrfqWZGrzq4XXLwRT5P6nbhWrbSQqDE28fShUYGs1PDSqg52Fsal61
	JTE8saxoDHbMaPNQxQUTwmxphsyLuwMPgTUSt6O4nbrBhNMtPeaNqbghjc97i/QRYIbdW13bo0e
	6MriyFh+D1hrQAUDlX82RbSSdA+XW9WAVltBEOVuDVeakRKCM3/pt5ZaVa5z1Q8en8rebf2xOUh
	chVToLSG1OqSi2JnAmFtiuNWk+gh+71rmw2iMUTDILL8EqKNA1tPVeUcwVRcBWI9mOrrWzsn/7p
	sCY3raZGD4G2iybwlqLNOwFL8drawAiW/YC/19CehNr9C5bF/RQyaeK/I9vfBmwjhQpF3hTYYMY
	oFC1FtckzkYHwqHwkfdHtwEMAaWAHSLrc5OkYR/TfwUqteFEa1EH2lvVbNA==
X-Received: by 2002:a17:902:f651:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f772339366mr29375205ad.41.1797980885590;
        Tue, 22 Dec 2026 15:08:05 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm77729995ad.59.2026.12.22.15.08.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:08:04 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test stack writes at a variable offset over spilled scalars
Date: Tue, 22 Dec 2026 15:07:43 -0800
Message-ID: <20261222230743.19188-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222230743.19188-1-priya13swarn@gmail.com>
References: <20261222230743.19188-1-priya13swarn@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An 8-byte store of a number below 8 at a variable offset into four slots
that hold spilled zeros: right after the stores of 0, after two paths
meet (where the slots that are not read again are cleaned), into four
slots of 4-byte zero stores (a spill of 0 and four zero bytes each), and
at an offset with holes that skips a slot the store could not keep (a
one-byte spill); each is followed by a table read with the value of one
slot. Unprivileged, they stay rejected, for the variable stack access.

Near variants that must stay rejected: a number that may be 15; a slot
that held 8 before the store, so that its value is 0 to 8 after it; an
unknown number, where the slot must be STACK_MISC as before; a read of a
slot of data bytes that the store may reach.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_var_off.c    | 284 ++++++++++++++++++
 1 file changed, 284 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_var_off.c b/tools/testing/selftests/bpf/progs/verifier_var_off.c
index bc45adafca3..caf178edbc3 100644
--- a/tools/testing/selftests/bpf/progs/verifier_var_off.c
+++ b/tools/testing/selftests/bpf/progs/verifier_var_off.c
@@ -805,4 +805,288 @@ __naked void stack_ptr_var_off_in_loop(void)
 "	::: __clobber_all);
 }
 
+__u8 var_write_table[8] SEC(".data.var_write_table");
+
+SEC("socket")
+__description("variable-offset stack write of a bounded number keeps spills bounded")
+__success __failure_unpriv
+__msg_unpriv("R2 variable stack access prohibited for !root")
+__naked void stack_var_write_spills(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write of a bounded number into 4-byte zero stores")
+__success __failure_unpriv
+__msg_unpriv("R2 variable stack access prohibited for !root")
+__naked void stack_var_write_zeros(void)
+{
+	asm volatile ("					\
+	*(u32 *)(r10 - 8) = 0;				\
+	*(u32 *)(r10 - 4) = 0;				\
+	*(u32 *)(r10 - 16) = 0;				\
+	*(u32 *)(r10 - 12) = 0;				\
+	*(u32 *)(r10 - 24) = 0;				\
+	*(u32 *)(r10 - 20) = 0;				\
+	*(u32 *)(r10 - 32) = 0;				\
+	*(u32 *)(r10 - 28) = 0;				\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write after two paths meet keeps spills bounded")
+__success __failure_unpriv
+__msg_unpriv("R2 variable stack access prohibited for !root")
+__naked void stack_var_write_after_branch(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	/* a block starts at l0: unread slots may be cleaned there */	\
+	if r0 == 0 goto l0_%=;				\
+	r6 += 0;					\
+l0_%=:	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write keeps the value it may not overwrite")
+__failure __msg("invalid access to map value, value_size=8 off=8 size=1")
+__naked void stack_var_write_keeps_old(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	/* fp-32 holds 8, one past the table */		\
+	r1 = 8;						\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	/* 0..7 if the store went to fp-32, else still 8 */	\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write of a number that may be 15")
+__failure __msg("invalid access to map value, value_size=8 off=15 size=1")
+__naked void stack_var_write_large(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 15;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write of an unknown number")
+__failure __log_level(2)
+__msg("*(u64 *)(r2 +0) = r6 {{.*}} fp-32=mmmmmmmm")
+__msg("math between map_value pointer and register with unbounded min value")
+__naked void stack_var_write_unknown(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 <<= 32;					\
+	call %[bpf_get_prandom_u32];			\
+	r6 |= r0;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write that skips a slot it could not keep")
+__success __failure_unpriv
+__msg_unpriv("R2 variable stack access prohibited for !root")
+__naked void stack_var_write_holes(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u8 *)(r10 - 24) = 1;				\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	/* fp-32 or fp-16, never fp-24 */		\
+	r0 &= 16;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 16);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write leaves a slot of data bytes unknown")
+__failure __log_level(2)
+__msg("fp-16=mmmmmmmm fp-24=scalar(smin=smin32=0,smax=umax=smax32=umax32=7,")
+__msg("math between map_value pointer and register with unbounded min value")
+__naked void stack_var_write_over_data(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	*(u8 *)(r10 - 9) = 1;				\
+	*(u8 *)(r10 - 10) = 1;				\
+	*(u8 *)(r10 - 11) = 1;				\
+	*(u8 *)(r10 - 12) = 1;				\
+	*(u8 *)(r10 - 13) = 1;				\
+	*(u8 *)(r10 - 14) = 1;				\
+	*(u8 *)(r10 - 15) = 1;				\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	/* the slot of data bytes stays unknown */	\
+	r6 = *(u64 *)(r10 - 16);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

