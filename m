Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787648;
	b=zTUkDZl21VwziSydPvObKRUQvhP43Lnn8FB6l3pElxwOjRBDOUgfmwVlUc5qHI5Xghro
	 wMoznaJeVUYDcYjV51AbzFg3Upha9HkU8/jx+r3ETZ3GaS6f9PGMnAYn9m402w8kFxeIo
	 2UFcbhkXli9u+qSDJpo19zQBgEr/elfF1Nlr/a3dAO9yVunQhNs6smVmEYaLEcqTzpAyS
	 Rl25yaH8ukFyH41VqKS1NoBPEOKtVR33uSpZt3BVnGIcgfyAAFldbi+Tt9GhybRP4ZtlY
	 ZvDxTM8aKgVFtfD23an97dRbp9bYW8WAZj2ZcwnSrCwmUfE8X8KGEw2beet8aliw8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=xqzVz6ODSkYQGOOS4atPg4sfU21QpjyJDmImHgKg0hMnxbtivhUKsLjTWa4J0PtuKLnc
	 9yc6t7V9wOvXpfkNOBFleBLzZ9dQT4U2cw+nDXa1s/wzRfN4RDwR1tkavDoVApxk9CwFn
	 nSyJRj0m75h2fF/SKO+Aw/W5vmLt1IImp0pvDqeJB2pL0PMBwG2vsJlpHfN/6nxHYE0iM
	 IhiALTAJRHFWrdhAdxFUZP12nRQi1yRo4URrKfXuqzJuqibwF9R2CQw9/i349PdfIQihD
	 CuHYOzShVyBTGJEWXsMis5e1pRoObeT7wBfU1zTKW8byOzwTp+X1SZcYiM5E9/VyiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4215606A684
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4215606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1545837f8f.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=ryO6GnJTyfmnpG895fDKGbfohvZQGw6GtjNXW3TWKrh4vaNqlq5lQ+ciPdT89gGej8
         VXb1gBAlb0HvvsL3VWPtScnUfwoV1XGjoz3CxycVXfHV6I/rmsiZhSWTHHCIJPbzcBb+
         g6pkP9fCDduIi+HKIhOCuxnHVb2Drg5fpwaCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=HE8t7ySSD6JLaJztaw+L+/GMywToATb0NAGIMDOexQvP2AuTYbNrzlYLclAhVflz4c
         FakKbTad01UbxGr46dU4aA3/loVrtZHVNiBzsz3kicZksfqWFL49BxEjSXHqbbeYj2vK
         cWk98sVm+8UiBvivKnoUA3W0gbbUKKCn2MJohcmjHtbwWK6b4UJ1LesJ31nKXrIgW8gg
         DHfp1OellllrDLv3i6UzE6upc8uag26uc/4t4tcmh/Vvdnap/X57ZLYyB2OYONtAsCxT
         29FeqA4TPxyJaE+wDS6ana5KAHFWl8GoTfok96gy6Z2R6KWaX8XGuI3G9aWYCPnYO7HL
         X3JQ==
X-Forwarded-Encrypted: i=1; AL+hErEfh3gO2/Uawg3c5oHZXSgZv96mBRrNGEdd7AiHwersUnyPagHkR7Q2d3EVkxyMGcvxKS1Yu1ziq7c4TcbUopE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSfDCU63xUOAmm9VRrOtAMGvFJAd9Z4XsIruLXBblAiuG6KIow
	TuBtH8Oaj8NAqweeivquh4b6Qshs/epfEUHQHQnziHNiFRz7yU4fnZh9MPtENZy8Dkk=
X-Gm-Gg: AZFdTZcwZpBhFBaG44ZQJBGfnbK1Zze3Z/N0C0fAQHD6Ox9+lW5Zx4yX1KCPWJI0n99
	PWXkZXRxuSGGnRZizyD+bd0ofMK2xFFYn72ZSRk4UXx5vbn0kbwu5jmfW7rh9UDLm8ao5vzH3eZ
	VJI0eDE73//b6nZxdwaZ3Mg2cFNEqas39flX/LB7XxCDrsuWjJAHymNN7S7xlzoMowwYYD+2Fen
	P6p2ethO8RR3Z6svvrB3W7lvXSO2PLdHzZBiQ+nSv+OhTSPElSet3pCrEMmBIpB+5jqCbPTQK4Z
	KNbCq3OVQH8udLk2ztUCMGzuTSqqe0cURYwRU4YBFbvjcFg7Ipd1H+IauBX1AkMBy9yH63sMhxV
	A1jPIXcSykdEjIk09XOo7+Ww82nGXs2QLqUXWOTgTAmz1Pc1FqWPl7pScMfXN4UI1dNMqld1dag
	W5o3Y5PFNnwnfYA40/njKYPuISaPUNOsSAk5woDdbInjST+1MHCWCvtuBS9WRF84kuiSynmPe+y
	4yfQbKhJ2RUOffWPD7BxFSAid5wdojrc/MDZY5IULOOk3zvimOKgDghQBE3xfefYFfto0fvgHrw
	TfXV0gEmHSLnNrOywNbUyHfiH3MIMjEvimA3fmKQP1Stpqo6Z3ze0EdiAlnB7IFn8dx5e0WZjco
	O9L2xszn9Fn0cF1HAEwDD4GT25TLDPZ6L4FDmfOHbR+8vCOLsKxmhbC8dD2C0sX3qMMOL+TFv5p
	pv1fp3sQGp6W8fNmI9K+dwGipxOleOIpdhIfrXDVI0/2Iqrykr4Ff27Hm8bRR5Nnwp2geqhAcld
	icA9Tq2dFxAH6yfhhtYaq2y2eM3w7IVLmOd4yS06Jk=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1

