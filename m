Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701533;
	b=kq6rLbtUpKGhiQqOfsW7sO4d6wUQV5LLLQ7XX0LwEKAetGE5xj7JQJUNcdi2Xvb3kBRn
	 CswrSv0b2tlGiplvJO5T2DtfaAsN8RoqoFC+nAQCkAEEjp/r9DoCWDPz5AO0oABpiYbJW
	 iIx0ZXSF1q//wXohcqQHSLGSTyaChmQXv753iomrj8UCosdtY3C3URAVZg+IgmndxK9Eu
	 GdOW9r5TCQYHnTZmN/APMeHrthS5R+uNJwUdljMfdIXywcTH2y+onSBYG3FraaUhozMtp
	 6nW1wf6p1PHa7nhEur7nGv6l4uxCyUT4O3T7CWr5dOpfsBqZGNQoFphHXW9XLGdBPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
	b=TKCUumGKtwsTjcILuUdBqPq/XedBVTiHo6ZpEo/XOknts5OvmLLsBfqfKxhnXeEittST
	 ZweyhCNyW2Do96M2X6sjhEbCI0TINEiB+aTbr6ct/oUGFqYXNW7zs/KJnm+0HU2UFf+Ty
	 HBp7CmPtGiuD9JthJ0J2kfJyjxOtierdTc4Q/nKrmS+Ue+n1oN7g2mT4Ibe/7egb99oBX
	 fSr58hON7a8WnfOydc2cV1Wj/ICL2jaUVS9jTTLPcef1CrX42LB8QRdQyoz76vGcAmKKJ
	 ERbMEu3bu5pd6pvxSySjntc18t0DgMNU3rrhxMwn0P62VGR2KJujZ6bT6iceUnDRW7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBRc9ZyG;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D52606A338
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D52606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBRc9ZyG
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so26365815e9.3
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701532; x=1797306332; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=UBRc9ZyGVM2pa3zJS6OJfw3nK6BQjhJ65yAsn+UYhLh0kUxYB7b64bPnhs3Wm/Ju8U
         pRCdee16NxA47HMNCZWvIdNsWsWETIYl9EsgZ3VaGkJ6LvOEddb9BomsRLKLvQ0jKODz
         f8Ii5YzzYmbJVS/eXCVkBcHPHQutR//8dHKF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701532; x=1797306332;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=VCcYwBc/b7b4EjWn+fn/ACsamSvlWxY/hs7F0Tl5QOHDpROnZjdndAB9yuDC3GWNWf
         1gcdwtD8quYdxh9YAqofYWD8pTsT4yVGJbkZHK4oYL+Nw7KBv20yh2S1R2lPpd8tvvGn
         zNXRK6m+heES+HjTNRTT0OkI8AltWU+kIrVYntoFYKKe8Zbu1L+7UNaZRF6BrX/VRGND
         wiv9Y+wR5hJCfvkvkos7AKAEGgzDAhaU2i5togyay4gkyF4xR2bEsRNWQ7MNiNnJZ/JP
         Ov056EapToRUHiPaMfT7K1n/1nRxg3kW4BnORJ+gmSI09d2tgRjn2iUFfjQjsyCGQQzS
         RcJw==
X-Forwarded-Encrypted: i=1; AL+hErEIkxlUKeTevG1qjivNen3By3vs28HRhX9RCd54epfZhcEfZGpBBiLKeZBZQTtbch5wnoR8f06pLY3bM5hCXio=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tpifwe4m6uiLywGggGA/CLPu3pEhaUNZQuSmQ49w9FiWCkFhb
	lJ6/0Ima6uJZUInFw/agNC685HgrjIiMI/gH12BPEW2MJ8C8vgfGic1TriMlK2kPMWU=
X-Gm-Gg: AZFdTZc02WKbIz5epN+9725hVf7gqCgSe9hI0NLZogm5nwClD2rzcgAIoQ/D3LRUjgW
	oriKAMSawviZ9j8APqHR8C0do4CQ2wFmyxQ1B1t934PHA/BqsdIe8sKuNiMhXBzZCBmsIDXvZtN
	aiiviDoN9IBaedXS1AOTBsQbYQrY5jM2uEQ2r7XDECG2cwU7c2CEg5545gcMjP19Uh0x7IiVBAO
	xxKQPDv4Tdmy+wRJTqBpAXDb/PJFeHtHaUhTSVkoAHqYFKeCq1ccXpGogPbzhSeJzRebmsCRWri
	rqbEwTDLTxm9XOEGWq8+rhu0r7QXOsBcToO6ysteeoyH3QBgb1MjxZfIl5pUkl+5xztE7Xck+y9
	yr/PNjos1ayuph2O5yRqeDx0MFcfih+kSFW4POztXABWWn+jQg7JSwGf/ALylCV3/1kx/0wmS3x
	plERVupfvleM0LSKfRGGTnJx6sY5ye7Ab9uYvz7M43Zsg1dxH8PZcDmZwTHI5qu/Cfv7dWR36sB
	Sh37MZJIHJLocKKDvWEee7vkdjiYvz+KjS3+MwOSFl8COmQZsURhAumOLwi3FJBYBU9pSxH9Hmp
	HtwWTboOcGPwIL4iARGZuLE9y0WI1sVHn+NMyfDPTgB+fqKDI0LXK1zGGSHhjMnbm2fVeUaB7Dy
	/Fp+hMWzOB3DyzsO+3l2irOCcoqsyPLxx6hQFmh3vZZ369BdUzM2sn4UI2O8djtW/2BzxCjjoou
	VBjKdT3jrsmvH87czuEJkNfcII9yG5q7dE7GuTocOlU5Nn3JJUlFK/kwQG/Ivb
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr24338425e9.7.1796701531662;
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm21140115e9.3.2026.12.07.19.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:19 -0800
Message-ID: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v3:

- Trim the series to the boot parameter (and mandatory infrastructure for
  that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
  selftest changes to follow separately in order to make it easier to
  review (Andrew)
- Split the removal of VM_SEALED_SYSMAP into its own patch

v2:

- Skip destructive vDSO tests on unsealed 32-bit x86 mappings
- Move the sysmap tests into selftests/mm (Lorenzo)
- Use shared vm_util helpers in the sysmap tests (Lorenzo)
- Use PROCMAP_QUERY for the vDSO lookup (Lorenzo)
- Keep test changes in separate patches (Lorenzo)
- Put the enforcement tests before the kernel changes (Lorenzo)
- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig (Lorenzo)
- Remove VM_SEALED_SYSMAP (Lorenzo)
- Seal mappings in __install_special_mapping() (Lorenzo)
- Leave a sealed uprobe trampoline mapped if optimisation fails
- Replace the boolean parameter with no_mseal_sys_mappings (Lorenzo)
- Drop MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON (Lorenzo)
- Drop the CHECKPOINT_RESTORE dependency (Lorenzo)
- Document the software which sealing breaks (Lorenzo)
- Keep Kconfig default-n regardless of CHECKPOINT_RESTORE (Andrei)
- Retain sealing by default when built in, with no_mseal_sys_mappings as
  the boot-time opt-out (Lorenzo)
- Explain the security rationale (Lorenzo)
- Describe the Meta/Reverie use case (Lorenzo)
- Skip general checks on unsealed kernels (Lorenzo)
- Add expect_sealed for strict CI checks (Jeff)
- Use the existing -T filter to exclude strict checks when needed (Jeff)
- Test that no_mseal_sys_mappings leaves mappings unsealed (Jeff)
- Add the vDSO mprotect() enforcement test (Jeff)

v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Leave sealed trampolines in place on optimisation failure
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           | 12 +++++++-----
 arch/arm64/kernel/vdso.c                        |  9 +++------
 arch/loongarch/kernel/vdso.c                    |  3 +--
 arch/riscv/kernel/vdso.c                        |  2 +-
 arch/s390/kernel/vdso.c                         |  2 +-
 arch/x86/entry/vdso/vma.c                       |  5 ++---
 arch/x86/kernel/uprobes.c                       |  2 +-
 include/linux/mm.h                              |  6 ------
 init/Kconfig                                    |  5 ++---
 kernel/events/uprobes.c                         |  2 +-
 lib/vdso/datastore.c                            |  2 +-
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.c                                        |  2 ++
 mm/vma.h                                        |  8 ++++++++
 security/Kconfig                                | 15 ++++++++++-----
 16 files changed, 59 insertions(+), 35 deletions(-)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.56.1

