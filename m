Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102732;
	b=2Ptglx6U2GRjkdOqFUzAl03CU/IVxA5Sz0znaYFRG0Xi0630wlt8m4XxRriULfsj9/6J
	 JxRZYsmcjZcVaY8G4hSmmjK6gEDGETN9fx/7vgjCN3ZfgbBslvwMBVDoRdJIv70FK/J2T
	 TWV3yx+VK9AkQWV8mC0ZmKpcQvYgb9amsjNOQwjmxFWnWUuqkLaa+W5LZ0Bb6PHrKbliS
	 IRPpV2g3AOv4MYZZI10N9qRI2e1nybQQYv2unHuY4+adLvJydHGpB0USdLVxw9R07DIo6
	 TJHpdjtWzV8SAAKy7TyypH+BTfA2QGbX8Lu13bWM6Fq+CiFXwY97oYdIpT1z10NfZFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jhFBlAZVXkWdclReQ8ObhXCZpdYfVkHGvZzE3AsRTDI=;
	b=eEAqaDyrKEEvmSvlNdkuQJP8/hGWEJNlcW4ZvJQ4TeqQIX9v9TTQzTRcZcMdwVRZLl7C
	 6OWynVvTpegAZzPLPGga1EiEJpZBfGNiVf6JIX50IizsnFc+m38hG8AGjTnlMO3FkxKWM
	 imXB34E9++3bRs9yeVPxhzXKa4ICxfAK6Ws66NTV/KH7tv+jq81+2dR3T3lfv8QTh4l8V
	 YfL/6ieNw/MCRKM/wDY/UTKT1dyWtmK61WGUb+D0vI3KqfLDMMR36uPllwT8kcW3Iz7Yr
	 gmI1W9kWdeeBT9EQsFr68h3+srJhQqV4G3QgVvknfbuMfFqLDvP5gFf/NUXF7BKeIzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Tauzb2a1;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B9C606A32A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B9C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Tauzb2a1
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d1f92f073so277778eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 00:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798102731; x=1798707531; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhFBlAZVXkWdclReQ8ObhXCZpdYfVkHGvZzE3AsRTDI=;
        b=Tauzb2a1HZA79ZgazGCya3GziDn7fhwkm3qGncQoWSOBbeNg3lRkH9kjBUT9hYa2Dc
         DDif4zIVyj70Km0vbrwLtrDmP9vl4KpOZLukWaTaWFfYGahUJ7/a5SKWzxyKNTIeeWJl
         eW3Q2YPWSZp/PzY+Ft61Opsu1Lur1dO82sT049qhLqoocA74gbUCb2VqMLRtHp17zVE9
         5MzCbejjZR5/AZzZiCAKZ+gp17q8HuUQmswLxhPcJO/vsq+SV30VLKZHpVtmyhSbskK4
         /8oYR8gvpJfLf/+hsBxiNMoJN6SWF7yTGCWhM4OIczf/nL0k3BfggyDDA4nlHbPzlN8v
         m0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102731; x=1798707531;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhFBlAZVXkWdclReQ8ObhXCZpdYfVkHGvZzE3AsRTDI=;
        b=wvarNfNb+/HnkEF6Bgy2o6cy8drViGmLt6FLHqLcXUwsuWYjS1U3UuG9XQPpg6ndfs
         jHop1ydgcbBdMEjnmA4SXHKGxJ88POkYXjy1mK6qbb+UPIJSKGE+O4ehznUql+O2l3Xv
         owxusCQU7d1RhVKDSETvB9jLdK8AYr/9Xi9He6v+BT7b7YTwC4wHamtuupv1xD0u/yNp
         GFevDN0GmmWWhUguzc3ExMLyRP1Lr8+mMb5rLSWmr5kYrLHN56urTyUQpyHQZ+sQaGgm
         usBVVvysSvJbXva4r+s2qwbkaXKXV8iO6qpNd6IOCdX6c1kPpBxeubQpsFtgQwHQynd8
         U+ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHm9U2px+3RSTGs6pikEQLnq9W8dCxvbo1e3fdpkKvsSgo2EfSuStzRsSlW1SQgUBqjckGkb+QgcuhdLPnCxHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5tb1RaPFnkOXEz8gALmsbl+fIY1sk1E0KBC2MOtAXK5rQ649X
	QwnB1qVSweBZGDjb5wPY+hcnz4YvRlk0DCOdWuc6XBeIq9pQfdTHJVLDAvX7JRAeUGk=
X-Gm-Gg: AZFdTZfpae5zB8SUcaafBeuKF/DjWQbCWSIMxmddB06f9vdZ7nPi+p8w8Z4iIOg5P1x
	ABqGIdOSTXLG2Hj5LGrKBfuWZ9UJ/731TxR30AVdqONSC8wwLIN/yfcQMQvV3n0ScFoAd0XqMhB
	73+9Ql4Ps6A+5IKgELCvskDotG7htcXmK2IvKDHQRek4IFjKBE3HIvFrxbZVSCpgiHrThjSQL0p
	Ww3kqyQMaELgoB7FrvcBSme4Ne/MPeyZVTLhzviGiEUTJRYvsHIodY6W3OecA2EQMbN+6ZKRupc
	fZr/uBbgswckowII6480Qp0rgSSUvnopLZd0CscrmH2duli5iJOwoYUKvy/NqvkewXhA4XArhWV
	01501g0He34HGkmmUA97Km7b77H0KJLZYZV0kVIjcACcoiQ7usf0RBpeGtL7XF7/YOFQgy9PGxA
	K1LlD/NMYMZTxx7ls3wITDShUxuWYXdZCZK6R37heriXyhg1YPOMIMVRD7/allehg3DpgUs8Um/
	Qyovs+PTomw1TO91jFeCmsdxj/+JGNFstPH9M/6S9BGvMqqCo4rqitm+M7jwEFFvZ0e6r/KGLAp
	Wrcvn66LEJs0yq5OBSjEVqS7YW3/PjRquPF+fgrnFKYIhGqcVZ3gWsD+06Cxm4W+MRc=
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr14377773eec.2.1798102730601;
        Thu, 24 Dec 2026 00:58:50 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm49602768eec.18.2026.12.24.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:58:50 -0800 (PST)
From: Nylon Chen <nylon.chen@sifive.com>
Date: Thu, 24 Dec 2026 00:58:45 -0800
Subject: [PATCH v3 1/3] riscv: traps: Add support for vector misalignment
 handler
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
Message-Id: <20261224-riscv-vector-misaligned-v3-1-ccfa4e10bff0@sifive.com>
References: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
In-Reply-To: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Nylon Chen <nylon.chen@sifive.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102729; l=19633;
 i=nylon.chen@sifive.com; s=20260310; h=from:subject:message-id;
 bh=pQAHWmrnGJxfO/xsZThk4hCVqMb2+VgilXpG5FK+6xU=;
 b=Dlv5+za+fH8Tva1XmUK0/kGLMO0MGcX3xKIb6cmBYasi1DxqPBgyMcz4HLOQqAUI+xbMy+/dt
 rvj/mMnpimIB9T2217Epc6uY2Ax6mPepSmA4iYS15pgRpCzqMEM4PYy
X-Developer-Key: i=nylon.chen@sifive.com; a=ed25519;
 pk=+xtFLLbXfGd50d5UhR9oBzLTh+JLft7T60t3u7YMZPI=

If the hardware does not support misaligned vector accesses and the
firmware delegates the exception, tasks performing such accesses are
killed with SIGBUS, while scalar accesses are emulated by the kernel.

Add RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS to emulate all forms of
misaligned vector loads and stores issued by userspace. It is disabled by
default because the emulation is extremely slow, and it is independent of
the option probing the access speed.

Misaligned vector accesses issued by the kernel are not emulated, they
are bugs. The only kernel trap still handled is the one deliberately
caused by check_vector_unaligned_access_emulated().

The emulation works on the user's vector state saved in memory, without
holding the vector context, as accessing user memory may sleep. The
instruction may have changed since the trap, so all register accesses are
bounds checked.

As for scalar accesses, honor PR_UNALIGN_SIGBUS and the unaligned-trap
sysctl, and count PERF_COUNT_SW_ALIGNMENT_FAULTS.

With the new option, the per-CPU vector_misaligned_access is also used
when the access speed is selected at build time. Make hwprobe fall back to
the selected speed for CPUs which do not trap, as it did before.

Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 arch/riscv/Kconfig                     |  27 ++-
 arch/riscv/include/asm/vector.h        |   2 +
 arch/riscv/kernel/Makefile             |   1 +
 arch/riscv/kernel/sys_hwprobe.c        |  25 ++-
 arch/riscv/kernel/traps_misaligned.c   |  75 ++++++--
 arch/riscv/kernel/traps_v_misaligned.c | 318 +++++++++++++++++++++++++++++++++
 6 files changed, 420 insertions(+), 28 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index e7891a2a89da..bf3711f575df 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -968,11 +968,13 @@ config RISCV_SBI_FWFT_DELEGATE_MISALIGNED
 	  kernel emulation of these accesses to firmware emulation.
 
 	  Unfortunately, Linux's emulation is still incomplete. Namely, it
-	  currently does not handle vector instructions and KVM guest accesses.
-	  On platforms where these accesses would have been handled by firmware,
-	  enabling this causes unexpected kernel oopses, userspaces crashes and
-	  KVM guest crashes. If you are sure that these are not a problem for
-	  your platform, you can say Y here, which may improve performance.
+	  currently does not handle KVM guest accesses, and handles vector
+	  instructions only when they are issued by userspace and
+	  RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS is enabled. On platforms
+	  where these accesses would have been handled by firmware, enabling
+	  this causes unexpected kernel oopses, userspaces crashes and KVM
+	  guest crashes. If you are sure that these are not a problem for your
+	  platform, you can say Y here, which may improve performance.
 
 	  Saying N here will not worsen emulation support for unaligned accesses
 	  even in the case where the firmware also has incomplete support. It
@@ -1070,6 +1072,21 @@ config RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
 
 endchoice
 
+config RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS
+	bool "Emulate vector unaligned access where system support is missing"
+	depends on RISCV_ISA_V
+	select RISCV_VECTOR_MISALIGNED
+	help
+	  If misaligned vector loads and stores issued by userspace trap into
+	  the kernel because neither the hardware nor the firmware handles
+	  them, emulate them in software instead of sending SIGBUS to the
+	  task. Only accesses from userspace are emulated; misaligned vector
+	  accesses made by the kernel itself are never fixed up.
+
+	  Emulation is extremely slow, userspace should not rely on it.
+
+	  If you don't know what to do here, say N.
+
 source "arch/riscv/Kconfig.vendor"
 
 endmenu # "Platform type"
diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index cd09f32e1ea3..e72589416eaa 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -51,6 +51,8 @@ void put_cpu_vector_context(void);
 void riscv_v_thread_free(struct task_struct *tsk);
 void __init riscv_v_setup_ctx_cache(void);
 void riscv_v_thread_alloc(struct task_struct *tsk);
+int misaligned_v_ld_emulator(struct pt_regs *regs, unsigned long insn);
+int misaligned_v_st_emulator(struct pt_regs *regs, unsigned long insn);
 void __init update_regset_vector_info(unsigned long size);
 
 static inline u32 riscv_v_flags(void)
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547..01615ae21742 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -76,6 +76,7 @@ obj-$(CONFIG_MMU) += vdso.o vdso/
 obj-$(CONFIG_RISCV_USER_CFI) += vdso_cfi/
 
 obj-$(CONFIG_RISCV_MISALIGNED)	+= traps_misaligned.o
+obj-$(CONFIG_RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS)	+= traps_v_misaligned.o
 obj-$(CONFIG_RISCV_MISALIGNED)	+= unaligned_access_speed.o
 obj-$(CONFIG_RISCV_PROBE_UNALIGNED_ACCESS)		+= copy-unaligned.o
 obj-$(CONFIG_RISCV_PROBE_VECTOR_UNALIGNED_ACCESS)	+= vec-copy-unaligned.o
diff --git a/arch/riscv/kernel/sys_hwprobe.c b/arch/riscv/kernel/sys_hwprobe.c
index cd7cf272e6e1..b95daf7af362 100644
--- a/arch/riscv/kernel/sys_hwprobe.c
+++ b/arch/riscv/kernel/sys_hwprobe.c
@@ -259,6 +259,18 @@ static u64 hwprobe_misaligned(const struct cpumask *cpus)
 }
 #endif
 
+/* Speed selected at build time, for CPUs whose speed was not measured. */
+static u64 hwprobe_vec_misaligned_default(void)
+{
+	if (IS_ENABLED(CONFIG_RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS))
+		return RISCV_HWPROBE_MISALIGNED_VECTOR_FAST;
+
+	if (IS_ENABLED(CONFIG_RISCV_SLOW_VECTOR_UNALIGNED_ACCESS))
+		return RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW;
+
+	return RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN;
+}
+
 #ifdef CONFIG_RISCV_VECTOR_MISALIGNED
 static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 {
@@ -267,7 +279,10 @@ static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 
 	/* Return if supported or not even if speed wasn't probed */
 	for_each_cpu(cpu, cpus) {
-		int this_perf = per_cpu(vector_misaligned_access, cpu);
+		u64 this_perf = per_cpu(vector_misaligned_access, cpu);
+
+		if (this_perf == RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN)
+			this_perf = hwprobe_vec_misaligned_default();
 
 		if (perf == -1ULL)
 			perf = this_perf;
@@ -286,13 +301,7 @@ static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 #else
 static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 {
-	if (IS_ENABLED(CONFIG_RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS))
-		return RISCV_HWPROBE_MISALIGNED_VECTOR_FAST;
-
-	if (IS_ENABLED(CONFIG_RISCV_SLOW_VECTOR_UNALIGNED_ACCESS))
-		return RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW;
-
-	return RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN;
+	return hwprobe_vec_misaligned_default();
 }
 #endif
 
diff --git a/arch/riscv/kernel/traps_misaligned.c b/arch/riscv/kernel/traps_misaligned.c
index 6e8ae6c66322..656c44ac2436 100644
--- a/arch/riscv/kernel/traps_misaligned.c
+++ b/arch/riscv/kernel/traps_misaligned.c
@@ -191,27 +191,61 @@ union reg_data {
 int unaligned_enabled __read_mostly = 1;	/* Enabled by default */
 
 #ifdef CONFIG_RISCV_VECTOR_MISALIGNED
-static int handle_vector_misaligned_load(struct pt_regs *regs)
+/*
+ * check_vector_unaligned_access_emulated() deliberately issues a misaligned
+ * vector load from the kernel while the state of this CPU is still UNKNOWN.
+ * Record that the access trapped and skip the instruction.
+ */
+static bool handle_vector_misaligned_probe(struct pt_regs *regs, unsigned long insn)
 {
-	unsigned long epc = regs->epc;
-	unsigned long insn;
+	long *mas_ptr = this_cpu_ptr(&vector_misaligned_access);
 
-	if (get_insn(regs, epc, &insn))
-		return -1;
+	if (*mas_ptr != RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN)
+		return false;
+
+	*mas_ptr = RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED;
+	regs->epc += INSN_LEN(insn);
 
-	/* Only return 0 when in check_vector_unaligned_access_emulated */
-	if (*this_cpu_ptr(&vector_misaligned_access) == RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN) {
-		*this_cpu_ptr(&vector_misaligned_access) = RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED;
-		regs->epc = epc + INSN_LEN(insn);
+	return true;
+}
+
+/* Only misaligned vector accesses from userspace are emulated. */
+static bool vector_misaligned_can_emulate(struct pt_regs *regs)
+{
+	return IS_ENABLED(CONFIG_RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS) &&
+	       has_vector() && user_mode(regs) && unaligned_enabled &&
+	       !(current->thread.align_ctl & PR_UNALIGN_SIGBUS);
+}
+
+static int handle_vector_misaligned_load(struct pt_regs *regs, unsigned long insn)
+{
+	if (!user_mode(regs) && handle_vector_misaligned_probe(regs, insn))
 		return 0;
-	}
 
-	/* If vector instruction we don't emulate it yet */
-	regs->epc = epc;
-	return -1;
+	perf_sw_event(PERF_COUNT_SW_ALIGNMENT_FAULTS, 1, regs, regs->badaddr);
+
+	if (!vector_misaligned_can_emulate(regs))
+		return -1;
+
+	return misaligned_v_ld_emulator(regs, insn);
+}
+
+static int handle_vector_misaligned_store(struct pt_regs *regs, unsigned long insn)
+{
+	perf_sw_event(PERF_COUNT_SW_ALIGNMENT_FAULTS, 1, regs, regs->badaddr);
+
+	if (!vector_misaligned_can_emulate(regs))
+		return -1;
+
+	return misaligned_v_st_emulator(regs, insn);
 }
 #else
-static int handle_vector_misaligned_load(struct pt_regs *regs)
+static int handle_vector_misaligned_load(struct pt_regs *regs, unsigned long insn)
+{
+	return -1;
+}
+
+static int handle_vector_misaligned_store(struct pt_regs *regs, unsigned long insn)
 {
 	return -1;
 }
@@ -434,7 +468,7 @@ int handle_misaligned_load(struct pt_regs *regs)
 			return -1;
 
 		if (insn_is_vector(insn))
-			return handle_vector_misaligned_load(regs);
+			return handle_vector_misaligned_load(regs, insn);
 	}
 
 	if (IS_ENABLED(CONFIG_RISCV_SCALAR_MISALIGNED))
@@ -445,6 +479,17 @@ int handle_misaligned_load(struct pt_regs *regs)
 
 int handle_misaligned_store(struct pt_regs *regs)
 {
+	unsigned long epc = regs->epc;
+	unsigned long insn;
+
+	if (IS_ENABLED(CONFIG_RISCV_VECTOR_MISALIGNED)) {
+		if (get_insn(regs, epc, &insn))
+			return -1;
+
+		if (insn_is_vector(insn))
+			return handle_vector_misaligned_store(regs, insn);
+	}
+
 	if (IS_ENABLED(CONFIG_RISCV_SCALAR_MISALIGNED))
 		return handle_scalar_misaligned_store(regs);
 
diff --git a/arch/riscv/kernel/traps_v_misaligned.c b/arch/riscv/kernel/traps_v_misaligned.c
new file mode 100644
index 000000000000..85e6eb3c90c9
--- /dev/null
+++ b/arch/riscv/kernel/traps_v_misaligned.c
@@ -0,0 +1,318 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ *
+ * Copyright (c) 2025 SiFive Inc.
+ *
+ * Authors:
+ *   Nylon Chen <nylon.chen@sifive.com>
+ *   Zong Li <zong.li@sifive.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/errno.h>
+#include <linux/log2.h>
+#include <linux/sched.h>
+#include <linux/string.h>
+#include <linux/uaccess.h>
+
+#include <asm/csr.h>
+#include <asm/insn.h>
+#include <asm/ptrace.h>
+#include <asm/vector.h>
+
+/* Fields of the vector load/store instructions */
+#define V_VD(insn)		RV_X(insn, 7, 5)
+#define V_WIDTH(insn)		RV_X(insn, 12, 3)
+#define V_RS1(insn)		RV_X(insn, 15, 5)
+#define V_RS2(insn)		RV_X(insn, 20, 5)
+#define V_VS2(insn)		RV_X(insn, 20, 5)
+#define V_UMOP(insn)		RV_X(insn, 20, 5)
+#define V_VM(insn)		RV_X(insn, 25, 1)
+#define V_MOP(insn)		RV_X(insn, 26, 2)
+#define V_MEW(insn)		RV_X(insn, 28, 1)
+#define V_NF(insn)		RV_X(insn, 29, 3)
+
+#define V_MOP_UNIT_STRIDE	0
+#define V_MOP_INDEXED_UNORDERED	1
+#define V_MOP_STRIDED		2
+#define V_MOP_INDEXED_ORDERED	3
+
+/* lumop/sumop, only for V_MOP_UNIT_STRIDE */
+#define V_UMOP_NORMAL		0
+#define V_UMOP_WHOLE_REG	8
+#define V_UMOP_FAULT_ONLY_FIRST	16
+
+/*
+ * VLEN_MAX defines the maximum vector length supported by the emulator.
+ * The mask array size must be at least VLEN_MAX / 8 bytes to hold v0 mask.
+ * Current hardware implementations typically have VLEN of 128-1024 bits.
+ * We use 4096 bits (512 bytes) as a reasonable upper bound that covers
+ * known implementations while keeping stack usage manageable.
+ */
+#define VLEN_MAX 4096
+
+struct v_ldst {
+	ulong base;		/* rs1 */
+	ulong stride;		/* bytes between elements, unless indexed */
+	ulong vl;		/* number of elements */
+	ulong vlenb;
+	ulong vd;		/* first data register */
+	ulong vs2;		/* first index register, if indexed */
+	ulong len;		/* bytes per data element */
+	ulong index_len;	/* bytes per index element, if indexed */
+	ulong nf;		/* fields per segment */
+	ulong emul;		/* registers per field */
+	bool indexed;
+	bool fault_only_first;
+	bool masked;
+	u8 mask[VLEN_MAX / 8];
+};
+
+/* The slot of x0 in pt_regs holds epc, so x0 must be special-cased. */
+static ulong get_gpr(struct pt_regs *regs, ulong reg)
+{
+	return reg ? ((ulong *)regs)[reg] : 0;
+}
+
+/*
+ * save_user_vstate - Move the user's vector state from hardware to memory.
+ *
+ * The emulators only work on the saved state, which is loaded back to hardware
+ * on return to userspace. Do not hold on to the vector context meanwhile, as
+ * accessing user memory may sleep.
+ */
+static void save_user_vstate(struct pt_regs *regs)
+{
+	get_cpu_vector_context();
+	riscv_v_vstate_save(&current->thread.vstate, regs);
+	riscv_v_vstate_set_restore(current, regs);
+	put_cpu_vector_context();
+}
+
+/*
+ * vreg_ptr - Locate bytes of a vector register in the saved user context.
+ *
+ * Registers are accessed in current->thread.vstate.datap, see
+ * save_user_vstate().
+ *
+ * The instruction is read back from user memory after the trap, so it may not
+ * be the one the hardware decoded. Never trust it to stay within v0-v31.
+ */
+static u8 *vreg_ptr(ulong vlenb, ulong which, ulong pos, ulong size)
+{
+	u8 *vdata = current->thread.vstate.datap;
+	ulong offset = which * vlenb + pos;
+
+	if (!vdata || offset + size > 32 * vlenb)
+		return NULL;
+
+	return vdata + offset;
+}
+
+/* set_vreg - Write bytes into a vector register at a specific position. */
+static bool set_vreg(ulong vlenb, ulong which, ulong pos, ulong size,
+		     const u8 *bytes)
+{
+	u8 *reg = vreg_ptr(vlenb, which, pos, size);
+
+	if (!reg)
+		return false;
+
+	memcpy(reg, bytes, size);
+	return true;
+}
+
+/* get_vreg - Read bytes from a vector register at a specific position. */
+static bool get_vreg(ulong vlenb, ulong which, ulong pos, ulong size, void *bytes)
+{
+	const u8 *reg = vreg_ptr(vlenb, which, pos, size);
+
+	if (!reg)
+		return false;
+
+	memcpy(bytes, reg, size);
+	return true;
+}
+
+/*
+ * decode_v_ldst - Decode a vector load/store and fetch its operands.
+ *
+ * Return false if @insn is not a valid vector memory access with major opcode
+ * @opcode, or cannot be emulated.
+ */
+static bool decode_v_ldst(struct pt_regs *regs, ulong insn, ulong opcode,
+			  struct v_ldst *op)
+{
+	struct __riscv_v_ext_state *vstate = &current->thread.vstate;
+	ulong vsew = FIELD_GET(VTYPE_VSEW, vstate->vtype);
+	ulong vlmul = FIELD_GET(VTYPE_VLMUL, vstate->vtype);
+	ulong eew = V_WIDTH(insn) & 3;		/* log2 of the encoded bytes */
+
+	if ((insn & __INSN_OPCODE_MASK) != opcode || V_MEW(insn))
+		return false;
+
+	/* Elements are at most 64 bits, the callers size their buffers for that */
+	if (vsew > 3)
+		return false;
+
+	op->base = get_gpr(regs, V_RS1(insn));
+	op->vl = vstate->vl;
+	op->vlenb = vstate->vlenb;
+	op->vd = V_VD(insn);
+	op->vs2 = V_VS2(insn);
+	op->len = 1UL << eew;
+	op->nf = V_NF(insn) + 1;
+	op->masked = !V_VM(insn);
+	op->indexed = false;
+	op->fault_only_first = false;
+
+	/* EMUL = EEW / SEW * LMUL, a fractional EMUL takes a full register */
+	vlmul = (vlmul + eew - vsew) & 7;
+
+	switch (V_MOP(insn)) {
+	case V_MOP_UNIT_STRIDE:
+		switch (V_UMOP(insn)) {
+		case V_UMOP_NORMAL:
+			break;
+		case V_UMOP_FAULT_ONLY_FIRST:
+			if (opcode != RVV_OPCODE_VL)
+				return false;
+			op->fault_only_first = true;
+			break;
+		case V_UMOP_WHOLE_REG:
+			/* nf is the number of registers, vl is ignored */
+			if (op->masked || !is_power_of_2(op->nf))
+				return false;
+			op->vl = (op->nf * op->vlenb) >> eew;
+			op->nf = 1;
+			break;
+		default:
+			return false;
+		}
+		op->stride = op->nf * op->len;
+		break;
+	case V_MOP_STRIDED:
+		op->stride = get_gpr(regs, V_RS2(insn));
+		break;
+	case V_MOP_INDEXED_UNORDERED:
+	case V_MOP_INDEXED_ORDERED:
+		/* The encoded width is that of the index, data uses SEW and LMUL */
+		op->indexed = true;
+		op->index_len = op->len;
+		op->len = 1UL << vsew;
+		vlmul = FIELD_GET(VTYPE_VLMUL, vstate->vtype);
+		break;
+	}
+
+	op->emul = vlmul & 4 ? 1 : 1UL << vlmul;
+
+	/* No instruction operates on more than 8 * vlenb elements. */
+	if (op->vlenb > sizeof(op->mask) || op->vl > 8 * op->vlenb)
+		return false;
+
+	return !op->masked || get_vreg(op->vlenb, 0, 0, op->vlenb, op->mask);
+}
+
+static bool element_is_active(const struct v_ldst *op, ulong i)
+{
+	return !op->masked || ((op->mask[i / 8] >> (i % 8)) & 1);
+}
+
+static bool element_addr(const struct v_ldst *op, ulong i, ulong *addr)
+{
+	u64 index = 0;
+
+	if (!op->indexed) {
+		*addr = op->base + i * op->stride;
+		return true;
+	}
+
+	if (!get_vreg(op->vlenb, op->vs2, i * op->index_len, op->index_len, &index))
+		return false;
+
+	*addr = op->base + index;
+	return true;
+}
+
+int misaligned_v_ld_emulator(struct pt_regs *regs, unsigned long insn)
+{
+	struct __riscv_v_ext_state *vstate = &current->thread.vstate;
+	u8 bytes[8 * sizeof(u64)];
+	struct v_ldst op;
+	ulong addr;
+
+	save_user_vstate(regs);
+
+	if (!decode_v_ldst(regs, insn, RVV_OPCODE_VL, &op))
+		return -EINVAL;
+
+	for (ulong i = vstate->vstart; i < op.vl; i++) {
+		if (!element_is_active(&op, i))
+			continue;
+
+		if (!element_addr(&op, i, &addr))
+			return -EINVAL;
+
+		vstate->vstart = i;
+
+		if (copy_from_user(bytes, (u8 __user *)addr, op.nf * op.len)) {
+			/*
+			 * Past element 0, a fault-only-first load trims vl to
+			 * the elements loaded so far instead of raising the
+			 * fault.
+			 */
+			if (!op.fault_only_first || i == 0)
+				return -EFAULT;
+			vstate->vl = i;
+			break;
+		}
+
+		for (ulong seg = 0; seg < op.nf; seg++) {
+			if (!set_vreg(op.vlenb, op.vd + seg * op.emul, i * op.len,
+				      op.len, &bytes[seg * op.len]))
+				return -EINVAL;
+		}
+	}
+
+	vstate->vstart = 0;
+	regs->epc += INSN_LEN(insn);
+
+	return 0;
+}
+
+int misaligned_v_st_emulator(struct pt_regs *regs, unsigned long insn)
+{
+	struct __riscv_v_ext_state *vstate = &current->thread.vstate;
+	u8 bytes[8 * sizeof(u64)];
+	struct v_ldst op;
+	ulong addr;
+
+	save_user_vstate(regs);
+
+	if (!decode_v_ldst(regs, insn, RVV_OPCODE_VS, &op))
+		return -EINVAL;
+
+	for (ulong i = vstate->vstart; i < op.vl; i++) {
+		if (!element_is_active(&op, i))
+			continue;
+
+		if (!element_addr(&op, i, &addr))
+			return -EINVAL;
+
+		for (ulong seg = 0; seg < op.nf; seg++) {
+			if (!get_vreg(op.vlenb, op.vd + seg * op.emul, i * op.len,
+				      op.len, &bytes[seg * op.len]))
+				return -EINVAL;
+		}
+
+		vstate->vstart = i;
+
+		if (copy_to_user((u8 __user *)addr, bytes, op.nf * op.len))
+			return -EFAULT;
+	}
+
+	vstate->vstart = 0;
+	regs->epc += INSN_LEN(insn);
+
+	return 0;
+}

-- 
2.43.7

