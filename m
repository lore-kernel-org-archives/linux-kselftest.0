Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862787;
	b=OZyZTSpJhOztb5bx9Y8IeFEzw4eVqEjlKXTRO6/Cu9Kz0XMuhCmELsT88LxW6MOch5CO
	 qs0AjkBy6k/9N2MnDkAe0iX7STRJYyDA7OSgKgsOdr94T8HFxaKXo0l6x1Xxzn/C26sOI
	 f7oIHtXOdGN8OwA1ORdyjMg8o0qbp4gDKCR/swwGj2UdDcDVFOUUTt8D1Unc0Cb+krKMv
	 fh2lRxV1oOYZXXSoXRlNHdDbWptI402DEkEvC0Ycx2RQwcUDogAvcxiH4QsrDyyN+G+fl
	 kf1wdIHWTZTLCe9KJenVuT7nSygGMXCPCpIUQHHYro0A2tAPcNN80dELDcbx5urXkoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=xRUC+6gRJlsru4Hd1DHRpkg0zDsolWVH7dOTQxY19mxMTv4+qlGXxZa8GXG5sWdgljvm
	 Sk6oN+7yAUJh3jEmM0KmH3vxh3YoHKUD8VuufFkQ8peB62bdrgNJGDVhCTF/s0rTdXMqj
	 24to8iJM4UZMdv0YLHR0O9UTD1qkKmZWKyHbfKBglKtkYURGaz3sNYBxAv79hogj4UQrG
	 UwuubQ4fRVZLE3fX3ehVWPgFdNUm2fTHabxlITf1lwsADxoZTnuSRfjz/osy+qryWNklB
	 bitXtiwVBjiy5bnK2x8clkN96FdEpNF9ZOphO2TPRC9y5CoCXK6dqKPOAlxp64Q3saw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F19606A681
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F19606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1633404d50.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=YCOXzJzzsJQ8bXrTFNg8GqbG+aU5sSJYx6mMfRA1mL/GPSqCWqdl/vx5hAR1itKVqX
         6aXIR4i37sowEbBoDTy0Jlfm2TMfWMS2+gfxT6Uho84/lQTe9x15vdG8VcubuYb3+TAl
         UZMZ7OQRYsAuZTWYiywlYjEWpTbcT+kGPSNK0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=P+HyvaRIWEZr9jIJAswZgjqzb8H0hX4W0ZwAUdgA5x5nYue/gUX59ep5Sb5DgoQP3Q
         fK1JcaLCfkZpmHSC7d93pDWL33aVaruBxt5FE8E68GERZiiWdVnoBlIjKZoIiUBqIXCA
         4DMohJhW1Itc184wdvGCA6NkzlllLrslZ2ayLhqu+6y+HpSlQuJtX5XUUYgUYgehZ1b1
         Dywbis/Iw75/7b6zt5xfhHCGElUrwEIOtripNqM9TcKd+x2dWZJ3PIFAQFpLNjRyEddS
         xwf3H9KHAlHJuBUUbkf3u+ZRq66oFLfPIIsfrgbz1Wn8AAMduOK1MGpLqcMxDzu+PYAi
         NUgg==
X-Forwarded-Encrypted: i=1; AL+hErGCGG6WHURWTTqp0hN3iyywq/SibzIpHCZDPuIRFUYgBJezFXngw+h/CHP9EW/xUEkPRnOvC47f28sGs11Q8LM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8PkZLPXjprMz6XwHWkfcP9Jj15o9+ZuuKECOmB8HtlSKIprWO
	9qUEHxC8FIjBaUJ43MfQgrjJbN+BtHPG+T9m7/pRkFsNnuJPlLAqj+FPKHKdEbSFl7E=
X-Gm-Gg: AZFdTZdPG6RSsEv/1SG5ZaO1GAAzttHGjZIlkCQ89rVc7hXCTTLV9DgtTLkINlN6nEk
	NMPxJD1R5H/PxKsHB8w6wmbbvDIlVVnPNOzX4FI++cdlDZzhblyX/IrZnRGRwOFK3zpWpobQ8Hr
	Msw4MxUwj030DW6kysywAU4kdFre3pl/lq5KZ4uqPjFBU1JcnnqJo5J7LEuBV3jEOh/wWlmAkrI
	SQ0jJDrWCBWirNK2tQE26o2+XYt9xcvcRssuV9PwOw3QzAfiwTMeAhFsdWQmkZpy5F+MIVZ3Kf5
	zInDxVqMtO3ToMr20oemsny72CGWG2iDXuP31ZAfGR6sbFt2v1L2Cs31zoXV2sfkjQdJboVhd35
	4X7Rfqb99go0QBMe7bzv+Lj62iiSveKnb+DWvCPPUimYhQT6ZqnevJl2NC9vZUaNL17dej9zUPg
	X9DmQSQvUtQdqD65RyfW5qxqC0ATN5kirOQDIZOQzILv+H2lmlNnwFbl7T63xUxo0KtV5vzs8H3
	crY5y8gbWffGJfusxF1q9C1EI1cVTwAAihMPNKU5MygRezkakjSbxGfPJhnQnePYniuLz+L5ojF
	sWPiVSmP8baP4YF6S2zMpklyin+kiToZyRkZsoAkkLZ8K8urhvFME86JnUFZk1WDadMGDMOufir
	YcroDzLWjTcfcRlq0d1sPwiSTJ+GNKA61JhDVDNhMfxdqG2B5ZtKYicZWF+R3p8fZkCzbz5INRg
	U41137fs8j7U8oH+5sCYBLvwES7oLPr5v0yQRJjlfiZ7UebrWXCWRQ/QvwnnAiAQ31cT45aBlZy
	i9/JoQ8oBUrjGEjRr0=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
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
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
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

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris
