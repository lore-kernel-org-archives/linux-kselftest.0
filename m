Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871435;
	b=1T/XbRfl53wtwCohqd3AFbsWYqVry7Xmg0SNtLugSFsHpiTDfDegjaLnS7gjSuTAdK9G
	 4Hijijy+7f7ggtSevt+Hk4TMysozltq8iH/qhJ7PytSeBKc7nvKcOQo0O+17UATykkEd4
	 6bPrmE01YbZpdAHMaumERwFYYCvsQfpSJ0MITM7bT/nqD9X5aAi1sOiFMi5YJPT6gfyx+
	 LI7ZQWleUHtUsRniQ+XlKaDfAVzppNs9h1Je7/0ADXCLAYq+KUEtzahkN+CoGBM+OPMZg
	 CHWzhB1SoaE5Ihi4viGmccCQIQFE7dgos4qkYttTDeuy4T7kZvxQDXfdpCZj+2NsLMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=I5VEA64lyYi/YZgk4EDW9TuXLmRQWxwkC3ax8BLK0hZDUDsOMwfBnKTGxOB+/M72Jmeg
	 7VHARrMSllXNNWlEW3RU9jFUPpigjUp2srfj5fZM6mS6EvAKCQtDIiBwLckYrKN+ydiuG
	 8INdn/Vk2OYQeQKBMYqMt+Gd8R1SpMDUjUzPNYQGcWNCUJFY9o6mISvdVOY1JowIsZWgA
	 Err9ILy22cJG321nDtNoC27p5bzITEw/JKg7B5EZ+Pg5N+XAh3p8QAJHfE8nJbp3AME2e
	 goXnTiPook8CLm0EPStczpUdi664vExPgZ81HBpP7E6mKBDPImP3OEu4LB5nO4vbHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B03A606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B03A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b10d24345dso13753437b3.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=gGhz7cH74RGO9IIu9qT9DDLYInq1Lz9ISFkDhPHzz91YfPRISX4ctsThrv62lK5xvx
         Itee9jgZuEYBaz6jtXVoPByo7AAq8hOdD/Kdp4ckZrwJhQ1wZ/kPII5ByoWmjgAkNgf9
         EktEFe6bPji/S1dfScPF03VwW3AokACugLf/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=2Rw0pc31P6IQKZh4uwemTraBpcIVTHQzHVHYBQeIW4mvnn4BX6OkW69ro/yBAzhkZc
         jTWv8c8MtUnsAl0M8Z1HUX6Yq9KBGET4A44qhg5WSbVo5VVsI3EL0T8r8XjTd+pQI0JT
         5MCubLUCHaUbcKX4A7Ye4w92lgPhALfkw0E/Keuy4/bnLDp3fvXuUNVqnb7qOpGP3eUY
         efoDgLyoKjU3MSkMDn31fTJx0Y8EEpRNbtvO1Vouckm2Bvcjq2yvmfgg0A1D6c4TP6tH
         5frqnB9ogM8wUR9bGg8imgVIj6OZB6JhK2j7l/DnUNc+UaTp0UETQxjtw4PKsscBiMkj
         HBYw==
X-Forwarded-Encrypted: i=1; AL+hErEq4mRBVCBJgnw+rRCjHoOuzGw4hjRMFNW7aPXvG2A5sW23snF9qbl7QD3s1DlOl5XK4pfydsif3dvI2IBbmBQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QXl3UIhD6xFEyKPRhBtz95SrU865F+fHDjanANqcaUbllS6gn
	g0+wPOOD/enjdki/lUAaMQj3qQ5swtWke2ScCFgqQLgipeMHAaLUVJKWmFi9psUtWJk=
X-Gm-Gg: AZFdTZfav+U7AMP8fRsKhtvD+AlQmXGIM6xnEdOf0mwTEf+FMzHQmUvsVSNs4/rgvQq
	IlNism/uyoiQ5uhkV1NVc9vtv0HDM/ebz+KcoQvXyWNs5IIWUuF22L2MsOuaa8LZgSfGT4rRBmb
	DP3vdjOnryMB8t1eU0teLzx9v6goJ7Me7f8NcPN4ZGKoi7r+KD4GEPyaMxkLDahBysz21xj8lBb
	3R/zkWzH5pko42gPMnrgSdWpG6g9Uc+o8mIsXdJwXsarkEKWn0cmU6fm4CsPhCHadpVFw3tN3yJ
	aEVQNjOglwhTeJuBNxLP8bvC/iUp9FFFc7N4B8kuFrIaQdAOlBfkgBLDg3jMohAehsYTsz7gf/r
	Awg13Sm/NPbMRVwJwdFFxOOFfPkEU9gmmeOqry07aym0wfowEBVdTlaAtnecsZz8clgTl0cS20p
	2He7qT1jx7b9NvoUrvgAoiQ7uiBOwVt1iSH0c9OwtHj5bjDs15YL9agtI8AlP7no3akxhKFicWa
	CS0FVTdKmwdPHAMiQS/qwJHoQIIRZ7MHLfWN1y8aZCu08hTojB6YTjN5xWRhiJGVFZgl5aLilQ6
	qNCDrU9iWYJU92wy3sxWoZwVyqqlOkUZigHijfNsyOBXfxwYDxUtyWN47wgayvrbcFZis5Lv5Yo
	f+mzvshEjloMsr1nRdfHHiFlZiCVsLvA6Dcug9VgJd3IrwG19InYzItWE58s91A+BfGqlsqkW+A
	yMNS2G7k2rLh3wPJUCBEZ+ndXtKTHSzvRyTkuYNZbxGdn3X1owQkM43o4L3Og1/9o0ftw+ToYIq
	y0BxfOmyyskpBjl1h1/
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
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
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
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

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P
