Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782786;
	b=lDVfnr/UIQYbSyvDUxFmErjuQynn7V2QOdeQk2sBrfTYVaU2r122yD5BUMBQuCDmT+sT
	 Cf23N2L3g/RPuw18g4/2qRpmt5COaEKNFfVQAMatWO7LFYv99fInZmHyrYTM3ITEz6ao/
	 b49EPtLkqsTyn5xwNKbkfsNe26XwogvH3dlIXlcjCddPR/QdmmjWpb4QL7y3Iyhk9+4CZ
	 PRQYBtal7Cxia/6tx1KAz1C2MNf6VvWGQGrsJ208hlEOggT9DIVmWZwMA1SZps5xM6ydz
	 tcwX/BiCIGA1DSF0LNLWf2YrTauA4xVWUbQ5w+4oRbza3GQNFA7ZfaOcNsv02MVAeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=vFWD9g5wm7BfeYGuT1PCFTbKKOLcv2LUjdypYeHYL71QROLiq9gkKq4WgEiEfpX0iMOt
	 HYmpjhTpiB6HVRU7LIR/6JOM64Z2lEcFMclQvF3A7qZB6op03wnh3UOCJVQnBcQAp3uV7
	 eQkXtjjzyCtVZK9xgBlHXz1RZn8v4TuSSEXjQU4om/5lRP4cPo8eDIK6/LT3dvH8l3+mo
	 voRf3DFg5e9BCzz5Tbnuc+TGvY++pyMdAhKc75yuGIvvfpLPJ3Drqu1GfYX8b6w0+rSLm
	 dgnLAXivLv+gk6duqy3fa5W8DS9+NUPsZtkmXEv8aj6iO4vmpJSn82XQcj2uk2df/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB80606A32F
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso1447245e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=RFrL0ESeHP7sMYupKvtOc3y0ICr97F40iVHvM48pPFfqjkM2BDdcPyUjftW5Gd5oh3
         N+1Qo52qn/iGxd/oU9xQRvIi+uvwTOaSv6iUJcPH2wi61Hf01S95hM+q1GS1k/h5gqnk
         77MQ8SUOsgIvOIp+KtlHsDfS62o5j+5bzVMQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=1+lFFmOuz+gJ+ssBOX5iGETrmNBbRkyOpGXNwrq8cR25Qy/Bm5ByHg4C4O/MzkEoVA
         BuYQYwRkZz8oDpuQB8IaywTUOO9tNFvudWzllPLpKk1LmjQgKqEmfIcpatqgJ7i6Bm1w
         J3aPAp9XNuLwbM1XRp3oYlVHn0RslNJTkmRr2tZVFSLPLna9LTJ4rLZQbjDJ/rEoEEdU
         j0i9S2W6KDOg/jv6DayRE5KcmV4gL3hyDSqx73icCAXie3nLDg7qDHafko1eeF0Cjm8G
         zlgMg9WP2WGVr+/CqS0B83dDf/qUqruXyI86inl5fOKod6YE4bYU+JqpgPKtrL8zQLmE
         f/aQ==
X-Forwarded-Encrypted: i=1; AL+hErErtb8zC0iNqCQKmfYUIRu4hutcwyABte0+T1DH6Bp7j/4cmMpriluYTyqSZhzhhsCngYq/4N/jGBHs2OkxETc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpHQEJOfLL67s2DPsJ/8O88tB5K5KayW69StpZyreY3GVQOQam
	H+mgFUt+VhC6bg323JWnTxU62kv2t2H67qGqiamnxwyc4mfSfIVmKPwSKJ1TfnX14tc=
X-Gm-Gg: AZFdTZcT/vzF54/XER7DF3/RJ/JO+8r3XJmQufjLU5onoDodhT19iKxM/pTBXXbd6SZ
	1B376ml1aTfdKZtiDvm/1CkHAyMk0oMx0rzdP2bCy3/F5Lvopfu/VTTm0VALFrq5wFrorhHDnaz
	G61aVIYMVrGmVePe4AdcPXf04427kqs2fU80gRA6THG/XHwOrvRKum946K78WaVWHWESSGcYZqU
	AlR9FP8YDJAMKCpZ+aU2BSl2xiJBf+pzxaLjXJEEF7mRg6g/WKHE2vxS1sWhDPIzzcEpZJJRprN
	zX1C1pPL78LxUt7Y7hQHdtkf69cvZySmDfEDB7UF249wPaJXKIlKOD823eAFUWHMawIGVhHDD02
	jjqmdD1t2djPdnrkiqSePaSg+gr/Z7XMpSkSepRRv0vJpyoKsmGFBLrD7JRtWGX2qo5GhtvqdoL
	9ehgpOGnyrxbZpJbzgSkfWJ5q4HhoRNGQx57hhExUjl271b1kIOuOBTN7ThT0TbuHFBfit7iRI9
	zCP+Nq9YOPVY8Jp3m3jX30UV7ZYlZyUYf5ZulFJc1PAbp6W4gV3YwoH7WgPv7LEJW6aE66wgG2T
	FHfNg+FGraKZBhDTVT2maRra/z3vM8EFkJZeCLuncS0/8KTr8ICxEuTMcGce3s9fFfw0nfZ5DGP
	Ikvj2xvJN1Mif43WXUtGQu0ka7qwftoBDgNoyYHBcLK/EVvH1hLteN5THrHkyPHQUvJ8YGyXIP2
	B99Wr9teh50pgsJhvO9UKBRjoht68O3Ul/LzGHPtrRw+NGcgThpMQOEtOUnAt3YKabs4AesuGHg
	iAJnrQzvLTl1XVHzL/mnUqSTI7JseAi0opSVKQqhxI=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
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
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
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
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.
