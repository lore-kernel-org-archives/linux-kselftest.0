Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102732;
	b=kdD8+zlTD+ki4QhbLhYmU218Nr8rUOOgFZ95n2lEOmS3lhzvcg8DgFKlyvoc4LttqyGe
	 tJnai15p1ZOVOJVG9Fz7q5TfSRDJxe0qoZPGR5M79br6TFfC/19Ogj2g2id9MciEWplRj
	 JBm5U9EgJs3zmlQXgwbKLSk/nHzUJWeq16euEPhrPqixjUDvMTLN3bOxn1KVy+Q0ci/0k
	 Ouch5L1z4HO+hMGaSZXT5FB2UDQBC+ff7cUbNaTIDmIK7SShdZNZjaNfbtc866DHEbJH7
	 vgTLMaTSKBV04eaj0UDDxCStQACX0Dv7hSxxXgxylGbDQwcPP0bQzCi4NGBi07wrrGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hd33WFq6ReLQ0FpgNln0zPuJPwCv6ccTiok35jBbfbg=;
	b=Y4G65R+C3Xl9ZwAQm/f9d9ucsQsRLyu9zqWAfx2PjeVaIscrqRxgJJT1DuaKP0TEchf9
	 zwqit5b9/AbGAcQGQiN9QBBe1xloEwoKl6KBaXNYUG7aNOEsJBUUwmUtyltnd6acXgO2t
	 1tbwuzf/cZkdw52tSQqbTh8G+DOCQ+CC6F53hQwPHHPSBE5le2hoBuY/ZhGEQGJ2p98+D
	 G2Fov90UZx9eahptNPbIo4qNMtV/xVumc5JK3Fdi6ncwqU1HtJIl0rR2R2kI+xzFh1a5W
	 i+F3CGXudS0qSpHTWvyLb+UuBxPXBSj9qHX5GjfDt8SZDc9qnpCsTWE4CxA1FAATRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=CqM3MxlB;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33801606A33B
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 08:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33801606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=CqM3MxlB
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso170927eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 00:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798102731; x=1798707531; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hd33WFq6ReLQ0FpgNln0zPuJPwCv6ccTiok35jBbfbg=;
        b=CqM3MxlBoH/VNJlezQHuh+9uZo4b6Qw9tdrIEJiRrC4Y+V6+12bCPrUAPNwterTKFO
         K5+FyleY7xBfv3dOxSDAtq2QWEPgQ4GSPaURCm3XNaGUaP/mVPbL1isRXGYLxsVjamjA
         A2N27c0GCPJANBX8JdpgX/aw+qMZyFk81i7Ii8Y5B3mzWuCAS0cH7Vx/cT0IbY9SzXPp
         oig9QvgY5/aRrrMwd0ZnZ8WaI5y9iJVORcXxEgOwlVvSlrJXWaFsBzW/9ab28rJfEwOD
         B5W2c15Rf2g//vydurmOoUHr/V2fCbJ3MXm5CivvJQhGcrQLOmfhoBd5TInbV82Z5uh8
         e5AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102731; x=1798707531;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hd33WFq6ReLQ0FpgNln0zPuJPwCv6ccTiok35jBbfbg=;
        b=UdSOkIds7IuN+qg9yKiMsiY5DRlPyxN+/PJy8SyFbg7gJzjQZ7XXEai1Sj99TT5r3v
         +GwM/IUK9wZbpvtGgyY+FmyQpgCW0sS/V90IuClFvQWJE9KDXUo4fgTNmnt9+Gl5A8PA
         al1JP4qzFs/pZOx1LTHj4KV4ljiK21TEp5g/b4Xv9g+2WT2ErX0QsqTEWl+Pxk+y3A0s
         zouNSMrl3tmI/U2LvpsQX9eR6B14nlG2LEaJAiLAGhWyAyHFyNl8XD37kqyPNrc6q5jN
         MfIm6RcnUWUb5agksgD+R4/M5zoiiDN8WMNU5RfR32SfptAAMaNHKTJiUlX4eJNlgp4X
         f9hw==
X-Forwarded-Encrypted: i=1; AL+hErFOv3f1KJVy+r88vsrFBMy5szkZ+fyABjwBMYi30cn81AhED0D8dhNxopdRw/txqPE6dtFYJVc/SjwzXpPho5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZvGcdRKqyEIRWShLQhlH6uC9w32pJS9KDvglS1L7yAHthg7t2
	SQfG7/5Kgov+hwqZRBxTp/CwHXxuEOETgv7pBt9tfVCgfSdaw0hXP2N3xOnZIsKbXRvWYcSAZcj
	+u/02sDopuA==
X-Gm-Gg: AZFdTZdqeicRi4F8/VD8vhCPHmNPdMr5SGUW/eRVKjfMQLyBVMDwuyECOcfJJdVrRlv
	P6glDt6g5Qlxzkx/4wvAWHF1tAHUc22u14Rzc2IybyjqeMa3x33ktl+KBmGv5+BQD7Jffwt9mm0
	q3BLZMR4a4pbFAeiaG+Ub3+Rsl8KDhDjS4sOV/l3b8YHM+J75XUEPhve6tJ8PeOCBjvz7nQyyp1
	PihOc2LLSv9Iz2wQjqBZ80DyWGjkyGeL643lba5dlYnSsIrAU/0mjXgmCh2ZJlMeqCv+J8ErXT/
	Obtg4WDxb0R5d7+96U7fOd/PM3WcomrPFvd2pUrIvaXcBUm23ZnQ0a3zsHTm/wVnO/f0zEQND8B
	FN91Ub373TcUONv9eqUjP0MPGVt2CfkFkqILnH9/e7w9EIci+9xMqW6eYJbl/e63PZFy+YSeEEy
	GoQhsN41YLPdr642zmCvrALa8kaaE8JLASpghtkyHWsPO6pTGG9Xinp3gDdjGAPQ0RPdGUhYHxZ
	Im5O0/LtfENhanO5WHTjsgAazJi8aNIfec6WbqaD4jK3yLsLG7eI9ldoSuvG6pjeypkNyd6BXpv
	Hd8ZNBOQmCkPxHrXTQwSGXCJEa+LXcyUdRC12nKW8wETOp8rbNP+wY9Ofc4ZLZghZpy6QPMlHll
	iP+2f/0HZXSB2
X-Received: by 2002:a05:7301:6589:b0:38a:cc6b:bba4 with SMTP id 5a478bee46e88-38b277e5eeemr12209458eec.26.1798102731328;
        Thu, 24 Dec 2026 00:58:51 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm49602768eec.18.2026.12.24.00.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:58:51 -0800 (PST)
From: Nylon Chen <nylon.chen@sifive.com>
Date: Thu, 24 Dec 2026 00:58:46 -0800
Subject: [PATCH v3 2/3] riscv: hwprobe: Report emulated misaligned vector
 accesses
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
Message-Id: <20261224-riscv-vector-misaligned-v3-2-ccfa4e10bff0@sifive.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102729; l=3616;
 i=nylon.chen@sifive.com; s=20260310; h=from:subject:message-id;
 bh=POaXYXQVc0DAuxi/Y2rNsmKqKnlsTPXrSlXZN69huq0=;
 b=pR5ze4FMaRQ2gbxG5p4kJVq4sD6bo8R4F7KS+tScyIIh0EZnT3loaLx/9+gR0Z050iJ6EyA01
 3v86rllPVaIDceg3IKhtu+jj9lXftJ945/WZKvUCu/h6KwGKjd7cepv
X-Developer-Key: i=nylon.chen@sifive.com; a=ed25519;
 pk=+xtFLLbXfGd50d5UhR9oBzLTh+JLft7T60t3u7YMZPI=

RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED is documented as generating a
misaligned address fault. This is not the case if the kernel emulates the
accesses, but userspace should still be able to tell that they are
extremely slow and avoid them.

Add RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED, with the same value and
meaning as its scalar counterpart, and report it if the accesses trap and
RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS is enabled.

Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 Documentation/arch/riscv/hwprobe.rst  | 4 ++++
 arch/riscv/Kconfig                    | 4 +++-
 arch/riscv/include/uapi/asm/hwprobe.h | 1 +
 arch/riscv/kernel/sys_hwprobe.c       | 5 +++++
 4 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/Documentation/arch/riscv/hwprobe.rst b/Documentation/arch/riscv/hwprobe.rst
index 8454a6ae6fd1..3e63286c1cc8 100644
--- a/Documentation/arch/riscv/hwprobe.rst
+++ b/Documentation/arch/riscv/hwprobe.rst
@@ -338,6 +338,10 @@ The following keys are defined:
   * :c:macro:`RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN`: The performance of misaligned
     vector accesses is unknown.
 
+  * :c:macro:`RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED`: Misaligned vector
+    accesses from userspace trap and are emulated by the kernel. These accesses
+    are always extremely slow.
+
   * :c:macro:`RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW`: 32-bit misaligned accesses using vector
     registers are slower than the equivalent quantity of byte accesses via vector registers.
     Misaligned accesses may be supported directly in hardware, or trapped and emulated by software.
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index bf3711f575df..3327c301dd9d 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -1083,7 +1083,9 @@ config RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS
 	  task. Only accesses from userspace are emulated; misaligned vector
 	  accesses made by the kernel itself are never fixed up.
 
-	  Emulation is extremely slow, userspace should not rely on it.
+	  Emulation is extremely slow. Userspace should not rely on it and
+	  can use the hwprobe vector misaligned performance key to detect it
+	  and avoid misaligned vector accesses.
 
 	  If you don't know what to do here, say N.
 
diff --git a/arch/riscv/include/uapi/asm/hwprobe.h b/arch/riscv/include/uapi/asm/hwprobe.h
index 9a121ee3b436..dddb9b28a1ba 100644
--- a/arch/riscv/include/uapi/asm/hwprobe.h
+++ b/arch/riscv/include/uapi/asm/hwprobe.h
@@ -107,6 +107,7 @@ struct riscv_hwprobe {
 #define		RISCV_HWPROBE_MISALIGNED_SCALAR_UNSUPPORTED	4
 #define RISCV_HWPROBE_KEY_MISALIGNED_VECTOR_PERF	10
 #define		RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN		0
+#define		RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED	1
 #define		RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW		2
 #define		RISCV_HWPROBE_MISALIGNED_VECTOR_FAST		3
 #define		RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED	4
diff --git a/arch/riscv/kernel/sys_hwprobe.c b/arch/riscv/kernel/sys_hwprobe.c
index b95daf7af362..e1df074c0e49 100644
--- a/arch/riscv/kernel/sys_hwprobe.c
+++ b/arch/riscv/kernel/sys_hwprobe.c
@@ -296,6 +296,11 @@ static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 	if (perf == -1ULL)
 		return RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN;
 
+	/* The accesses trap, but the kernel emulates them for userspace. */
+	if (IS_ENABLED(CONFIG_RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS) &&
+	    has_vector() && perf == RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED)
+		return RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED;
+
 	return perf;
 }
 #else

-- 
2.43.7

