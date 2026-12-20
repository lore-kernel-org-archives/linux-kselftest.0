Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782789;
	b=C1a3bzSS1YgqXAhYFfvHr+N4uRbgjpxbsVrXY+tHEpwHP7iqUgplB9gKJMnk1yP1WTxB
	 DN+aB0FUz77+4blGWEUEi+YrDESN7y58QFWEqiyropBJ+KvVp+x5NcLSqcocU4c5l247A
	 7NoALN85QPNSCljW4L4IZqTbBnNRi24Aq0HD9WWaDXG1o0bpF+7W5hjyStsswglU8OMQH
	 yKo/qvVSY8cBD1yx4U9UK48+LyawDtJGoJJFGL6aPanv54B9DafbJ3kpQSJqOcNudtzAc
	 zLrd6p/QBlCTjTTH6B9R8qjLtLGd6k6C8BNygTZ+GDgTR/e+xogMFOaZNAbAn7nKpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=q18K7pwGJZT3FTOh/fjz6NLmNe1BGIczXBsAohGr9YeTXg00X31o2CV/jjwsS7hSW7hw
	 Q2ZGJ5P678jHt47fBYEsCYTW/4RzWXgmHZbHwsWUJtPXgZzuUZrI/wOcg/zrjwMGNbt/x
	 3MwzmOflDEYx2E3gsqmVvwpc4lbrz+3VSKXdG7Ti0Ff3jrsyi/Jt8IDrXILnynFemQbpw
	 lret9wZrCRCGVirmrXWamjRCuXb/T5LJf8lrH3s425qSU7qZNiv+QCniJGR5XWuU8+mp4
	 p8cIQX+IDxhcmMDJpTgEJYET/UcM2OzqvTIXYTX8Pdb8AeUnjNyLuJi5KPhlU6R5Lug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA03606A33F
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA03606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efce145bdbso147580f8f.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=w0lChU5ny5M8Uh16sXqSJnw1P+lYPNtuszNTKiBVhSPprHS3vlJLfEOoCEmPZNfuTA
         tw9Ko7/CaAP7QxRVRbsTidgvp55k7zgxpo5vcgONw63CD71fA2ryLOCzNUd2fwIYtmKD
         Rf/YoGXzMprU9yGHLRd5xeIIkcYqZA/Mfg96I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=p/edHrnhayGu8gP/f73VqKfeS52JUlQI3qH7Mu4ucPFSp0HMTA3QFTjAOyOCOynsxS
         jFhJNijxZJcwybvGKgPDiUtyHAqDdKzdydFYVuV8VtHrwWugYHtellayRyX4hnDZXEUc
         NUS//3+1MVInZXJ051ETnR++KSn97lk2JgB55di54MdIJNhjH0XA4g82rxscB7Vjog9C
         3shnL1kCrx3R5vW9wkqEvYINRbYCutWtpceDi09h29KJ1Suo/nOTf9KcNIjAl2NJBffb
         W7akAkIw/DthhcaPZC7XjOvKdw/MnQwW0VOKCTInOgQWs9d7TC1SoP8v5wK7xAWRcDrh
         5JKg==
X-Forwarded-Encrypted: i=1; AL+hErEiBc+tdqNilT+yI6zBmimg6Ut5vIixSXkx2VsvBmx1yRTg/p7FShsnfYjHgxLQQWTOMoni/bSGS3c+UMDm7YU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2kx4gA4Am9r1iqqvCrcBQPNKqa7S6fhA4DL1YSbH+izKdmsbD
	YZRRsDHZfTT6RLh07E+rxd5phj/y8F8cx1C6QHVZdx0TqYFXZ+r14EFbSHbkIipKs9A=
X-Gm-Gg: AZFdTZePG+AQOUyKEIP0qc72dIvhVVWQhqFNfP7j9SOynAYz4aPlH5hQHwYfGGMSefz
	bBNbuLwXJx8VNea48mhXQ1HV5iSVZ+auSAyoV3KZH6gj8r7sA5LbfINeDRtEVyNL0e5bj7Bw1nh
	0592cMqnyNECtUlQJBfhpDCUrR7oIuPQM9UMfCASS9pjJfLgrAWJvbNNyvwSZe1QFJ9Mka/iZPR
	aPPlBTwbOyvdKB4vlwTydGbFFWlp3Rh3LYIpmD/ZG66ys2Elrb4QRqbwUpKyfUVlwYgy5vo+Tbr
	VVTYh/8Uus6iaUlQ3n4K+5OrTLLzjTBoc37TMj0w/sSJmt1WGLY9MbwR6d5hl+t6qiw77EN6V/T
	aoAd9Sl2ypQ9yxBu4RsD7cnsgdMZicooHvUIozEec9/f70wZNIT91BDsu9k3aihHHsj+QJSg3LC
	Ftyn4H7mKSeZGYh+nsW0lJNLHXyN1hNBCxMYEUjPJ5pK6tGbpOH6BQwRh92MsDdne4o9HGZH6Cy
	fTFXJwQekx4DILlWWJBhl9EmHqDIgBQxsegDDct9+Elie0b9YMwK6vJjRw8DZisvyhOqdcOVQfi
	6FR2OlHI+dlmuz+TDC9fq/N/Wvtfi7uZjS8iYkkFLWX+YWjShk7is7EmXxlQYWvvEaatnytEmbW
	9VgaCIPwclyj3drQQCM1bftKXws5zNyjBxRmrC7nZl23vjJg8eeQrfr8BfbHIahV88060Lm8kKa
	weeD95L0mQNLR8o9Kd5/bjR30KVh7xEbLJOjRpngbcc5/j8o9w8XDATmRcAgfk5YmMAHXeHgmvb
	8UEj283h9boJgmCr6X8IvYx62fVQVq27AJmbiBI1GrSiyYbDCtpXRV0Swa1kuyv
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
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
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris
