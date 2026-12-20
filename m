Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782783;
	b=EW7+KT2S/pP+ixs8jFIYMLGVRMPsuIGO7i9yiTjaWIZwGGD6wSx4cJ2IRJ5r/0+1FuZD
	 O6wQPTbO83BaZx1tS61qpkd/vuDJg/2V4MTi+zCLOdUEoGtYCzsJa5723WZevmvFgKKMc
	 1snUPjOwzNrpjYRO8qp5Nlkh3o71qjEV+kKJq4Sf34fn6tnWUkmEab18vy3MjRXMdeMGw
	 Kzb/RnFE3TsU5Rla0h/Q9t9R41keed+aizQfxraNHsdWNzkRl4t6Xh/3NuwW1iGg13oD5
	 fc1h96BQagkiS2xKsbJjqHfU3SgTVhKULH60raZwBdtk1s5pmm0AEp57ghyqWa53vkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=QvfjAh+gJ1JTr+Mi9/+0iSUxAWMLkJIURhB0RiViEGY5QiE+mL+LPk4TDJaHZ15mKLl/
	 9xrkfEdedILNwigCFgl9UXudJo3BtBbo8fL/VPOC7a3gCdf0bJKV/w8EGRxcGXYy1W8Xs
	 jirl1QNGGP+t6t2eW0xghco4it5EPvQObtVd9jM+JNlFK5U13yg9LMSesVG4yYL+9zAiT
	 wxzXoIg8B2H6gITsWpSE0pKOH/oeOFBobKJT116X+4Ca9DJCtjRIVFPDqdbys+7d12uSE
	 pTJ8PQQ5e6suB3/tMQqDIHL87tDzMeQWKAKRswnzevXcuQPLcGdrqdIFoM0J8zlrsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A395606A33B
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A395606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so25540935e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=uU6DiCrp1cG6nHzsSRtXEJDlMEgJClTPoQ/QeVLQORqLkllaMDUD0j4YU/cN9lB62y
         U0dhCdzFz0a6xGkngD/48gTzt01c4tPK6aEzycW8dXXooGx9bP/iMaw+fe5sYf88KK1f
         lMl7w90T86E44rlTvbLQAi299VIXKW0sJE5X8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=dvXSMAzi0I4jHKvd83h5Cd9T02aODXFiWHYBVMVTrv8EAtAeMwkPyM4WkMEIcl+cN/
         7Tk9kzilBrPGgE3iKs7p0AZ0FVEACKAfimg6BVHQ18VZGkg/8HMPkjtgvWcnHPFJKpfc
         HVQpnrcf07AJcYPzl1Hm8HrUCd7cmtht5vGPU26WyS4s/mZ27IM+ItjBoqldwqKZmnh3
         xdUGhhrmE2CV1YFft9Yc82a2TOl8qFjYZYSYlWymwslCB0+571TUyu5/kotAwT0pbR9n
         kAxJ0EB+UqJ2bDzrAjVVm/HpREgVkIoPQHyQT+5evO2ykzgaDeET02z2y5thHndHQw2n
         XBJg==
X-Forwarded-Encrypted: i=1; AL+hErHDSH7dSrPFPWQ6QJlCl0h24iUui9CGDD9utyCQMZuB6GXYUiRd+g+NEj5nsGEecgMYgQ+tpRcb+VG0jcUpf3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSopwWkyC5IhAyQMvkaQD51Bed0DK2vx+mWLkNKK53M6kUWmci
	CBk06Igfuf1qt0K3VHVd8MBRoRIhfW0qBlCZY7Vygh6ucdmiHQJA6/qZBGRSZsTgPNQ=
X-Gm-Gg: AZFdTZfYiM8SXvwa0DVPMskflbHY+Zyk5C+TjppbyF7erD3KMTongVWELX/ee3HNv3Z
	ccC71OL3JKADgvzP7zCct7YNceLCfe92sSp/rzUKd+0gSQN+c+jGW7eaAYWaK75YRZY+mYQ36+3
	pVZNAZypj3Vjc/zRUGHI7ANxXVrMmwNmhR4Lrv4z/9NaQSgsoRv3YOL08Vjd15382tFDThqIj1W
	H5eP9AuanMKG+1mvU9+E6ySHu1Rh2Jc6jCkKDLRfHoi5MiYS9H2RJtV+4vojgwtglvL3MtxFw15
	8BsnDwioZzXJ0/NwMAmyzjZuz+0BLhZMTRz5cJqX1g2Q/484XFSpvlouDUIE5QvqTufn6Jpsv3h
	A/3dMcNrZro6xorT2XQzc3cvMWQl8hG9DziwIBnT/74D1V0ZocXVAmQoCN0BbMInqpIp0361vv3
	Jc4uQaegdtGgPdRHDTCnzcE2I1nHhms9ov4vbanQOSraf/8f6AL6D6URI2pxpAI6TZwJXWg1nf0
	7CY7O5HT2keuPMR1+1ffH0xSJRM/SsdVnhHYgyriW1vd3qaHfw92+qOIe+yrZa4SXFajOt24hQA
	0D7klQx3IlbDE1z28Zf7uPM10Cpnfgrg6hIMJ2669B0LPO6/Ffkq1nor8WxZmTpwQjLsRSbbBke
	2dQ4ozXzw6szV4tbN+Xa8GlqHrdvZBao6/RITh6eqkdiLQmrqCf26D/6NNyHdNH277rhRuvaw/P
	fm6bBh+YKk39Lh1noiUXRhyH5jYoth/NgoX+szgOYW+P0y/eLHoM1FwlXhUCY5WIApUqS+orZM/
	SawJ9M82mEP9KZqyMAczSrQ2tsZXLo762akCacBj/M=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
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
	Peter Zijlstra <peterz@infradead.org>,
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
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
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.
