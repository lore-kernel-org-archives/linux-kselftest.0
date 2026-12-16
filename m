Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399164;
	b=Kr3kolUb+R5N0Er17/WjUmgw8hJXuHXWrJpqU0Firp29PwkRQaCUHwcOvTJ6YZGK4R3C
	 unuTm47z47O6Cf5OsC9PmRYfqFIyGhACr6ZwZdXtTKSbtkA0k3a5Rb1Aqc76wN1ptGJL8
	 iRC4sSKj+t8PsSlzqL1evcc+sHGcFpEqrTfrU7IpSZlVhJkvu+rpM55CIQPkX3X3dfgRY
	 Z5bDRafxN4SsDIt3MBgJ3nJSekB1aWqXKCr40k9UKTs8ZlevBHb+JRby1uLMeSTZphF1x
	 rnuczi/durN36V8LrA19es87L8SGij0h4yDr7jpZlz5DARRgiCCeCRV3NE7ttSxQgLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vye0AVetmj48pWlRAUkZGoGB7nS+goiiz8pr1bMgtP0=;
	b=Zb3VJXvWmsV9EcND7oxZC8Hv8VS6S/oLxaKcatABz2MWZ5cX54yR9TKYnxnZFt1D4KKK
	 Ex7dQGUEj/Tb46rZzgYXGs8+FqLZRnskxzh4zHgJpaRWLUSIgNeogYE4ntfG1NMHWQ3By
	 npB1DT1ElOqUhkJPJPyox9HfhlRQrcpULwW6RlpPsSSPFU0zzIzVkEyJTHdY/5+yxSXJ3
	 ybgj3F5l3e4MxEEq7xhepi/xh3ZETpsYosOstH/G8NY3T1a+jNxcy5xzIK4kxE6ymWamJ
	 xG8y/zXKmN6ragK1ud/ncgQVmQYhLOHYbXvD6ZI0/SFda8MEUxCidmxmZYGilNX/Ugg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZJIR3ekg;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6AB606A33E
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 05:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D6AB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZJIR3ekg
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so1650504eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 21:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399164; x=1798003964; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vye0AVetmj48pWlRAUkZGoGB7nS+goiiz8pr1bMgtP0=;
        b=ZJIR3ekgLDCGSUWz+RlnrU3TZBT86Ehprm2LwYO/2/REJ8x+JYyyRxtlraHfXy970i
         p5Hzei7ffjFX/t2nAjwv4uQ+RuOwGmt59fLI4q07goZY5iIIomxQECobxbDPiWpcRDfA
         SU+QtX8QtlSMC5Gak6dHVABOY/8n5U5ma17zvixCsi8OkhSvFrw8i9RvPl6rvrx1d5QT
         mhOh7sqE9fmxGLOLJFlgKDY1+KOV51Io5Wt9c4VlAXOT5LwYubGMt+7aHO7g/wdsUVxn
         npp8/di7J+iUBIEm9u5K42lFV5nwPmmHMv+auVjSBQBIeJeCWukq/DvFGhHcpWsqIHhZ
         qECQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399164; x=1798003964;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vye0AVetmj48pWlRAUkZGoGB7nS+goiiz8pr1bMgtP0=;
        b=CgnVEELjFsRKO0asGzn2ohqlENtjVapzQytBcn410KE4JC65kpcVKjG77/T8nVVZOp
         ctRXIku9j+RUhdpMaP3ZGGYfBcp3etKCKqh2/xWBSomOANOqIEJSoLbbxAKqOezj7r/u
         HXIjCqNQm/4TzilNTHs55LpE77LTcfsXxoHHtfzPMpGLdwYafTq+C5y77WeHOxwo9Rj6
         2A2EtrmtVumQs8iZHI0DNEZigmH53Jj0Kg+b2gbx4g7wOvSaIncTy9JGnDJiAYs+GttU
         ek1O2au7mnjzv/7oDIWVqntNBnkD9U1ZtfqRjaXWEAOG6E+9f6ys4qD3OrUZnsgrWAtZ
         tLgg==
X-Forwarded-Encrypted: i=1; AL+hErEdi25+uH8jim7ldsMxsYSBYVvnsuNTb14J+jhPOFRkZ9rPPNjHxy2CXDgyR7k0ArZOBsoDN3Th6befNwVBSbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE66/mHkWQFW+kugPfKnuwAqMSlJzwmHKFMr2+Fj5FJj2vrpTsz
	C2xg4piVmsU4DdDbKc169poFseJeszKYjhmS2wqTqb3oF6DeMu5O0001kfZyG4Ty8Mpi3EFQqnC
	fRJJEf0NqFg==
X-Received: from dyay20.prod.google.com ([2002:a05:693c:62d4:b0:38a:4697:cb25])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6ca1:b0:386:9e9c:867
 with SMTP id 5a478bee46e88-38a57b0d52emr1423262eec.10.1797399163135; Tue, 15
 Dec 2026 21:32:43 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:17 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-6-irogers@google.com>
Subject: [RFC PATCH v5 05/16] unwind_user: Support CFA based on any register
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

The minimal DWARF CFI interpreter maps a CFA based on any register
other than SP and FP to DWARF_CFI_CFA_REGISTER with the DWARF register
number in cfa_reg.  On s390, GCC may emit such a CFA in the stack clash
protector, using a scratch register as temporary frame pointer: for
frames larger than a few probe intervals it probes the stack in a loop
in which SP changes by the probe interval on every iteration.

In unwind_user_next_common(), handle UNWIND_USER_CFA_REGISTER by
resolving the base register via unwind_user_get_reg() when
state->regs_valid is set, and adding frame->cfa_off.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: rebased onto v4: add UNWIND_USER_CFA_REGISTER and cfa_reg to
 struct unwind_user_frame, translate them in kernel/unwind/user_cfi.c,
 and use add_user_off() for overflow/compat-width checking]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/unwind_user_types.h | 4 ++++
 kernel/unwind/user.c              | 9 +++++++++
 kernel/unwind/user_cfi.c          | 6 ++++--
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index 9d8b705b41b0..b4915b20cebc 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -57,6 +57,7 @@ struct unwind_stacktrace {
  *                              (DRAP or stack-realigned frame).
  * @UNWIND_USER_CFA_SP_INDIRECT: CFA = *(SP + @cfa_off) + @cfa_deref_off
  *                              (sigframe or stack-realigned frame).
+ * @UNWIND_USER_CFA_REGISTER: CFA = reg(@cfa_reg) + @cfa_off.
  */
 enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_UNDEFINED = 0,
@@ -64,6 +65,7 @@ enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_FP,
 	UNWIND_USER_CFA_FP_INDIRECT,
 	UNWIND_USER_CFA_SP_INDIRECT,
+	UNWIND_USER_CFA_REGISTER,
 };
 
 /**
@@ -99,6 +101,7 @@ enum unwind_user_reg_rule {
  * @fp_off: Byte offset used to load saved FP when @fp_rule is an offset rule.
  * @ra_off: Byte offset used to load saved RA when @ra_rule is an offset rule.
  * @cfa_rule: CFA computation mode (&enum unwind_user_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %UNWIND_USER_CFA_REGISTER.
  * @sp_rule: Recovery rule for SP (&enum unwind_user_reg_rule).
  * @sp_reg: DWARF register number holding saved SP when @sp_rule is
  *          %UNWIND_USER_REG_REGISTER.
@@ -117,6 +120,7 @@ struct unwind_user_frame {
 	s32 fp_off;
 	s32 ra_off;
 	u8 cfa_rule;
+	u8 cfa_reg;
 	u8 sp_rule;
 	u8 sp_reg;
 	u8 fp_rule;
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 37d806d38001..c4b87badd7ec 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -166,6 +166,15 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		    !add_user_off(cfa, frame->cfa_deref_off, state->ws, &cfa))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_CFA_REGISTER: {
+		unsigned long reg;
+
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &reg, frame->cfa_reg) ||
+		    !add_user_off(reg, frame->cfa_off, state->ws, &cfa))
+			return -EINVAL;
+		break;
+	}
 	default:
 		return -EINVAL;
 	}
diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
index 857e5a86681d..64b5ec561cd5 100644
--- a/kernel/unwind/user_cfi.c
+++ b/kernel/unwind/user_cfi.c
@@ -499,6 +499,8 @@ static enum unwind_user_cfa_rule cfi_to_user_cfa_rule(u8 cfa_rule)
 		return UNWIND_USER_CFA_FP_INDIRECT;
 	case DWARF_CFI_CFA_SP_INDIRECT:
 		return UNWIND_USER_CFA_SP_INDIRECT;
+	case DWARF_CFI_CFA_REGISTER:
+		return UNWIND_USER_CFA_REGISTER;
 	default:
 		return UNWIND_USER_CFA_UNDEFINED;
 	}
@@ -614,13 +616,12 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 
 	/*
 	 * Reject unsupported CFA, SP, and RA rules so callers may fall back to
-	 * FP. Register rules for SP, FP, and RA are forwarded to
+	 * FP. Register-based CFA and SP/FP/RA register rules are forwarded to
 	 * unwind_user_next_common(), which resolves them via
 	 * unwind_user_get_reg() when state->regs_valid is set (and degrades
 	 * unresolvable FP register rules to fp = 0).
 	 */
 	if (row.cfa_rule == DWARF_CFI_CFA_UNDEFINED ||
-	    row.cfa_rule == DWARF_CFI_CFA_REGISTER ||
 	    row.sp_rule == DWARF_CFI_RULE_UNDEFINED ||
 	    row.ra_rule == DWARF_CFI_RULE_VAL_OFFSET)
 		return -EINVAL;
@@ -632,6 +633,7 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 		.fp_off		= row.fp_off,
 		.ra_off		= row.ra_off,
 		.cfa_rule	= cfi_to_user_cfa_rule(row.cfa_rule),
+		.cfa_reg	= row.cfa_reg,
 		.sp_rule	= cfi_to_user_reg_rule(row.sp_rule),
 		.sp_reg		= row.sp_reg,
 		.fp_rule	= cfi_to_user_reg_rule(row.fp_rule),
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

