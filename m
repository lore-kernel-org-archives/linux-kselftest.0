Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176707;
	b=k6k0doPCl28KfNoLI+Y/x1mZuL04dGnHGDnYxzoA+UToHnx0K6RoLLVb+GHb1MLK9oQo
	 RcbmqFDOsQjjWR5SJTNHJF6Nl/FGCRVKo1eEb/RPBnFnnH5p/y4ZHsNIGYqahIuJgiqgN
	 OLVnpBlm7Oir+a6Es5DtwnIMbA0YoYuZbDWuhWZQf72tCQFoi18gMZvlRQOR9ZjDeJhNX
	 8vkOBt/SSf7LAmS67paRw9w9KvePFhPyAdtV2pnfolCsxPmULh4ninXkLJ/5OMep5kd5E
	 d2yDiKXwaCs7Ntfx7NSmv0GlNtuIOVlOwsLWcUHJvRBOESIFjNE6l3TU601Z3llAjow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=FZg8QEM4QXtdIaBI5iHBZPmmIps2P+DECbc0djkuDSnvlCFG0KauXvJLrvIyAlzX29TH
	 CjzFLCNePqzt0sYqs4/qkzMqiOVe74bxyYdQKfVBRa2bLSDPOqkEb3rE6R/hheyWf99L4
	 8A0YFMxyE+9spu1WLndwgv5lZ579cJon38KMKsu52fYZOF63fcJBTy/TuqrHeECpX2kAD
	 Mt4QaQ7IuMZOgS2MYZY8V0b4bhDQMxXzMO7kwGMoJu6WLmybIkB5mFKQwWTofT6vVxgms
	 dVEAZW6bSBZEe4Z2Bqlg29f4tW/rAXYa0TysfU7YechYvo8KnCRPNvr2QjBpjJr3EFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="HJ3/uIiW";
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3EE606A32A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3EE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HJ3/uIiW
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-675617e81f9so14674791d50.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HJ3/uIiW8Hm3AGWD5Wa8iM6y70SDU0U2nf7AF2XP5fE327AOZHzwvCOWyEjuXgL7qA
         +/9xeQzqfyMPv+3+/etbT/q0swasoQnviNh7+8cwbXi+XQLHzQt5Dt7uWQK+5Oe3WiSg
         QrV5cFDDE2ZxbiZEwwy8hORuZ78//UkVw8WZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=rQlvPDVOSBGmEh5kkyw1vS73dDwGtlJqAJ5rQHWFVLpMjCUDA6sybkZBL4ZPChbRnQ
         39CdpRDa4gaTusnIjLTUwTpBnNW96PemGT3kmjIoRiW+Dek0u4G3ekXUxUFfjNJ3C9Rf
         5Ky4UXZOD8HtUTVKkU4f/ddinDOsPJ6vehenzEF+D8t8amt6C36OFO5nZi6aDQI6OIhu
         rhlseCDF7lIDjRYHKUSFVpLFiep4yFmA6+Ya0AjvmAT08Q6uq7d5fUQq9CZTnXEoRCTV
         hiW59C3w5O27I0Z7S2SP0MsLVOl65TEmyycTLaoo1KtnP+fL4/wOQCLdA+Qz+4tiIeaC
         RzzA==
X-Forwarded-Encrypted: i=1; AL+hErEweb2o3WEvQU7gUxmbIfE1drOqsIr2wQhdBiMm/WMkt7c8ZJ0J8CSDeXwMPisRiCewRNOiS7r0uV6uc2XtsgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kHbqhfr4higfm8oFhuctlllwXPuHcKYUvknlU1RfqaQTtQCsW
	G/kJOLwjGLywSp6LLkIjcJsr7iPKD8nPOP0LzIT1bGPyTMfpPDZCv1/jtvm/v9EkiDQ=
X-Gm-Gg: AZFdTZeEEj9mdHQcFKH3BATOJrq+BiYA9LWySCYGsIqzzdpFv4RCDUvCjbkEHX+ks+a
	p3LZ6B+k3qj6hcMJltImI3zCbhxHBzJTYh79vtSUhW3oRktFLH4Ju2mF83FhpP2M9cMupREEuvx
	+4Kj8km1/q7X+hBkbc9TgYLeMojqPxyURJL0SvXV5HDijUAtoM/i6x2iSqa9JVHCQ9B/+rTFYFP
	/NJU1QjKn9lCdASAaMhubpaNGpBWuKy76dZvxYm8aS+wsR8dN50GYcFhAbZnAPv5JTU7KDElWRM
	JJikB3D26Mj0Q6MuV7ZD31x7H6DxTUBDgij9tVjTeEKQDbgKWmJnP8lg6XJ8QIw6QuQ/r9bWVZs
	qLUvl2vjl2sgH4+jXL4gpODwtFJ6E6mNM3QC1VtyP5r5lJIAgzLWbmGDDjtSwOqt23XjD99nRLv
	1iiapLgzy2fZReOjmiN70DllnjkS+Z1BJYB77kqS7J6/JgAQyD05LLWA6WBkppzWXTCWDtxBaGn
	PnI2JyzX96Lz3Vm4AdyVEpJzRg5QvDY0g4npCL+sbXYRKs3wuIUVYyZsDPPRUWufyoogdY736Dm
	lt0DN7ETAdVgZQBPPWPmBJMMcRL9XgowQu7Tp+1+B8X98CaDx5iEkvpGBSs7LZeMVwF2axOg+Q/
	zxPVxH564qaxjjp8nK/hs0gyZcGAYj1efAMxtonQ0nU7tKP9T0bPGm/atJaDIvHF2BK1lkbQGAW
	cOWcWjKWgOLjDLT2i29oBFZO8gI31ngVXGWXTFyrbgXySUpbBxc5cY4+hlggBcA5sqIV7AAPli5
	ealvKx+QXhbnxgRu7b37Fo=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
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

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris
