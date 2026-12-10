Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864809;
	b=ALaaV39lcpdvPc0BnVma1dcYlEHOfLhlEUyTAdj8lyRqyhclmNvKtg+45J2bk7XkdB1J
	 ZihKlvFmFhYq/ECWP08Z5F4Px672P9P8qyCO/z+RWRNw9jcWLsNty9vQAlwvyuDhU2Dy1
	 YRzkmmpt4Q7DXPAVcj/gFX10ejgcxmzT+vtlnZbSyikLDU2q2CydC9ZLpeV3R7S6WvZdH
	 AXSdC7WAXcJLvng0ZqHNxJFqCGPmxhjrVU1jACkAJ9mOEsLRFIfJVDrNFG0jVS5k7iVOD
	 tZVKoFOQ5ysyrzgaRG310KuCsd8IVrBn2NqyBZHCtxgSEFnYGHQFd7X2yfMK62xy3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=iHI7nmgDBHRpYfWh4Y9l9iG4nRylDSJfrLogphSnMSaeEHD6sZFjXtbH5U+gq46SStrf
	 ri8P/LuGm2ZVqvwDbua8ilIrxw0fUr9UdudN+bHbMj4ClBFTzzpGgypjT0XXFXBUi3GON
	 Yc1MSICkIzgfO4v2m7wH2LICkSt5JwgF8nwPEYqyc6CDw40V2YjXKvNNbrixgxTHHMDRR
	 TiLiltKRDJF2a9+5I28SAvhLJDQVPbL+2sLZVD+MAGXQV59It2JUnfdZll454hg5UGrJG
	 lIdGs+OfAZV2yudIy1W2M20vIu9AtLQsRewdIiE2+ww9iPAoQIYvPMO1UrgxNqAbccQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD15606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db6d4054eso1570899d50.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=hf0tY6OY7P9od2Qi0C1L0DPtT0SQOcccBCNawD2CUhwqpON6W/uXJWy+qrLu3AdSsx
         F2WubRSiu66liaqNNI+dccFMNl6NlqpEdLyKw/8LF7lEKST4z0KFcsUhR4U8vEeQFstq
         Hs0njz29EhkgMcLpGPvE15TxxcW5rqW62wcu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=AphgqUW0ZrNSwjeCF8V6bLe+LoyFz82NduUixseYcIdQYnRng0Zp8Z6xdJ91B2Y7Ds
         ubhGPuYir9io8VBml7tVxF3JgPYxYzSrQshVK6cwoFW06fOfCVMW+y2WGtAk1507hW4W
         hbFi7jlwK+0eDTaUzV3yPjM1qJi+47nbvJNExaxOaWhKB85U/knRIeTv5YLQKkSdW/jQ
         GMCD0IEanLlQngmyo0nWAjH8bW+okw7LafB0gVDLGv1j1sLV0G+296X8DXgyjvs6hhyt
         L49dzrIAr4RlKn4Mo+R8p6E9GD0ddKeMN8FgSJd8+Mn7CFmHDj7X/dd7lUtYafyfvHEl
         Uw+g==
X-Forwarded-Encrypted: i=1; AL+hErFU22x52QV6JQOq3X8t4GTVU7v15x7wu5ibhY5d1dVF49Peq+olGQs1g5V0uOQJFXAT0GxAd/GcA0eSb4o4ecE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gnSB/Br92vuJ2F88r9M+txaOKEQpRehFhNcyPBIdPmZubqmGs
	nZ6QEiu2Y8BxtpHahoC0Mrgy+95IQqmcYOmoJ+ns7NbtrWkmy8ZaXoBtpJSjQuUyPeQ=
X-Gm-Gg: AZFdTZc/wXf1kA8ASJnQZIId+qBqPR8Bhzbg3OycDCzjCjg5gB81fOa/r46SOBqfx1t
	qNvpMSmBEESLHTFjo5dCkmisZgegM6Iv5Q63UQKThRCbLD46cIVSzyQxHzdAnAbx7ecwxGLSqts
	E9qzFyKgcFbYXIZdTiWgVhmf1CsMT1IRvDXtdYXabPSmdt4RiTB1nHkzznu6adsPjv5vIdeozmh
	0Z6LwmlX806+yS/ltTWnS9cSqmvMGsyZJIUAHuH8rmgcduyqdpUy1tE+g8L0QLHb8yxWnG2s3QW
	jzgAdE6uHhf5jiCgiqFvxNPRCirmkeu2yFUfsxpyKJAgnjXPm4hVc0E6+h5FJtH3Yad222l1C5l
	Wwt6xWXsxuRgCBBWb9LK90JLjOhsAGrj8kcTYwNMoeWA6Y3uOoFapj/IvN+fSQerX1QTqxNybtZ
	isKitISgA7mEMMohyen1cyNUY/TW+SC2ESTAjiHZiaHeIrgBYWIS/bVkvH7ZwSGtDYtaifntm9H
	zlDoaan4r7UE8syzLju0exPkbnB/Px9r7TzHWqbTOjlbSwKC0UUBDp9Bal0VhxjXaMnrynasvgc
	avX1FA0GPU5qUxK6Er9WS3MN1RS9GgtfyKZtyFWQHXAKjd9Jz+6/IDV9Afl+omCza2xcXUv3JJJ
	Xf5B07jvY+zSEyRJd1zxNuGCF7syB9f6sZPcpMHmsnx9nwPtk3FeisaXPJFUpTeiTbg6IVt70s0
	PWdbWZcDOcx3F9ChN4bmzVDzhlyETT0Jwx0Uprx1HhbiG7/VArINIcaO8v/IplC1zs2cq6wsVom
	PnRuWyWKbv2w+YZ5wyt7OgXx3wxSM98aCUIegJb
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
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

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris
