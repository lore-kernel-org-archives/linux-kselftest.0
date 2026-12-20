Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782777;
	b=Suqwd+x63WcqvPEJ+uUq31K0eoW/sGfYiMPkrHO3QSx8NY8xmOhROI0oJkdGuA5DV9Zf
	 JN/V0vCuiHP+uTCJk6p/+2KaPKcANme8StJmMVihzJk7hthmJElOj7qz1IwVC7+Kfufuz
	 0ZgVBeqvtV8WulZsp46HDNlSJrdNrD3pV/W550GAEF20+w+jC1ya4WL5x93kktSghd4Jm
	 nLaHR5SKTDN3RP4waX+kupdm78/KdXlP3EA3Vm0yryrOIzddGtHVqXf++b9aI9x+oriXv
	 M/NB6aklnSMp2yd65Ttkw8FxVTx8vMCf8hSvNsCnYYVJ0RqA7b7xIH8ApKhF8i5oyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=J7+c36rnmaFv2yPNidCuZYKpiemGqKvb0z2krVnFCWWyNKjoOF/vtk/RHPcAxoTjz4Vp
	 e248wOtlmOvMetQgrefzzd5SscKj1xuG4Un1gJKxGq7u1hmQEgCowOl97+z0FHhA6+ewh
	 9mcHnPYUw1ZeORtWBCg3XpHB8mEOx6CzPXBUbelzj7FLsnkCX2YRWleZ+WsJfRqbYU7kT
	 fzGUITE3uZ4WAabnkcX4f8JDm0ZxmuuSxQkv9nYxYLHabdFK1YATRVE9TMFb6CfyU5aRb
	 meNfvTOEhjywZbBPHMH9pmjEv1fCz4+MCNHxzlJeiAHopE+j5OLd6lrM6yDFz3pgTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C4E606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so34205275e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=GydHCw82YDNi73P8CQ5Vg6M1vuqszKCD1iEVNTDPk1F+CJpTJ0XYq7a67qBTMeoHQH
         1e3AKNcG/TI2ucqTAUbOZFAdiiD0xRUzM58lByOJHvwwxq+FKIhTHHzJi7vFqgaRCx11
         rXOBehiayG1IknIMUVR9PZO+qadc9B+8jd7lE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=C+F4UofKBgurW1Ow4quAOkr0174POL9gLbyXKeOlAQnIeqTi+nRzF6AbXcZNXX3gWD
         FD5i+SlvE/0zIISyvD7ZBbzU7cIx5AZ0uMb5bzUFXt+zxWPlis+Tu5rYlBiBGyceG9JU
         8t84WVCkk3FR4NE8QRp2atTNuDR7VzdMA5xRejd6bIeMPtXFTkZL2zJrUK73r/+Edq2g
         6CBygIp4Tw6TV/zUzXDck0uiiRwpza3+SWYWVsCr/thaCubi29STGVQsdBfzgCP99QEl
         MFyr5TKD1yKBJZ3kz9sB2qR0vcvKsXBP5Z2eXPoB9byUGvtPviI3by+FkNOAdXrKFbOV
         gmTg==
X-Forwarded-Encrypted: i=1; AL+hErG1j0k/yASQ5DlT6wPllspdC1yaYKd/hVWaoFuy/T43Q8Rcul4rvvO1KN/Fdi8oJp0+kzOf12cJCRkh4N9ERqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQLKB6phph4mBj+z1fpjN5fMs2FOG93o8epI4JJ6uU36hiFQlO
	/zAKPJB8x3l8MVUvoJEgisdDmPhvnR31IqPHqy85055YEWCvwGwt4VkaAboT4NG2gPE=
X-Gm-Gg: AZFdTZd90T1P7ACGOTZ0QEKk/XXD80wzczItNuocreIrOKNnuRUfqyDux0yUXyRJf3g
	UDtGv8iQR4x0dWo6+AEnkR/7UwbsOYJpZJGRd4S8BP5jnRJ/Hk2qId1Ryt0lnoLLHLGRKwC2u0Z
	FDg9NxXQe5bEAlFWBwKd+kEXd9efpC3FfXWGxA8rDRiIyXAsBUdIPwBA6vGB8W0LeR5uXGLzqub
	Yg8tN76whjH0pjXahbPgmZz3Pb6fVKVqnOUfLYBNLxM94PE+tz84Of+1GIVSNL88D5ljBRVm4Wb
	0PMQkq1QSsS29T2ik7TUSnT2RAmKhOzkUWVwUBSQzXQd+AfWX/i0kOOnjEwcCcugKBEFHAKrgXO
	t8LN2Cve72EKX8zcGmS05JhJYz9EtG/vCbJYdZg0HgRk7HM6aycWHmaA2QeWQK5LhTKhtK/gPAB
	odKJ8ix8dcqnUATVirN+QXNBPQGAPf18fSdWfG72Tv9/elhPl6QDgnxL0XwTpcB60Pj39YYYiVw
	CTeh6OLlLx7Udh1D8srTywNY6oj+zk6y6mufIaljHAouXAO/38czVpn/NNdWXfT9ofDwTovUcFh
	L+NrMK+SOXwRm19VLCZL6mHRE/MuAHtdd6tt3ubK4F7RvhlYvnETHalDBCdTg8hcjJTtDnhWCBd
	AnuXKaL4GKB4dxhSAwFazH+c7t1mb07K7/jpFIRKqtlpu1r+hfw5wOaWd3kV4+ShQy8hjzWghGL
	A4KesryfzbxBR7x18cokijiwOcK3vWxcK6my9ELeq+tcADzLv9wvjaUuwTW7y8vy/M5Epw/KS7l
	iMwBl9aOXY2/Yesu/hy5zCJ2C1nJokcLVLD6prP/tmc7AS+E9OWXbLqdHah9SaJNg==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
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
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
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
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris
