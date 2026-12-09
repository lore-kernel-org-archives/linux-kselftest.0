Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854808;
	b=ceY9MBKduMtCmh+tSKBo7XQwOHn57vNrpk/Eawr/fL2p0awBCeYleX6jLM692WKrtiUC
	 DTNdBbQFys/UqxQ2PDofkuKt4cYvHJBZQd7iSBEGiRJggdC4gKkpdA0f1dvCz8Zc/+Q4o
	 ZKUyXI+lCLXzB9nr/P92nJW/dIloWWz2uCmO2sgIUItlLVDAssCh26HARUNWtYa01LFH4
	 MUbxUxAHrUnU+h8wXcf4vd6roN//sHruNaeRBF66vc/vNAAi1yo6GxGCxJZkxAeSW5J7D
	 de2cYo8UCzgpog/1bByszvQCqg1qvEJQqZE8D/kV2z59U/KGVad6O0xReBf6GZAqQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
	b=g2DLQiNcNUZPvCBHuSfw6yn2TbUUlzsas1DfihIbQczQ16Ysy6QYdfe973nP0WSmnPp/
	 K0jbtZQqxWcroY9i3J/ISgL4Rrt7CuxDxr51utn14yhApXot4qZcfOpmVnBvsUdCc6nNm
	 0sWDPzzggVWmX9AkAkA1U1RNHpBpCFwMAcq4rMz/7Kar7yp5eA1CGOwZm4rz5iQR/0Zqj
	 G7xwY4X7/RTw7IshIi8Q75hlEqbeAn5emqGYbZUQ2RbVH5B/a2d7vpv1E11q8MVIWOBJK
	 HNqntJm/ioesXtY7TiK/qiqnIZsOosiHze07xWwdFZsE8EkfVLN+MjIdOj1qAInc1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E196606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E196606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1212668f8f.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=x6H214zNKet77Zny0ptVMf1yRf/2rJ1TYO9dsc6eiUWbGltW0p3XWJkuTA3LmtMPXf
         FDz20R8PBJ+ay/E5CnwvzXLo9DtRBIe1SZI/z5Te7jh1OHbuCqnMGKNjtRt13qAHeRyo
         wpIA7eayUFQdqXxoeTg5uQv4MHcMdCGFKEnMpX0SscT0HDvUoAmnNtPv2RGofLfhtxgv
         +MaLttq4ysreX6HUr1AI2QXO/mMh5O3mh9VjyahN9+aoAntYZiH8WIvq5GiXel2laNV0
         D3ixXgBs/1wGq+KA9dINncH4fS/vUx0leb8/Oa/+Hc5fTAWqOwzP22Fmu7s5kf8zknnz
         HbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=sBrZ3e5St5+r3MR2Nz6GUTOh6MjHn5rxjpwF2bfc6l6i9uIYgfk1+wUSh5/SIeK3in
         Yzo7bSGDces+R1s9za08GrxaIiFDnEUbaEIuzDzkpWIrXE0ESByoXolxfImC+2H9hosu
         wtN0t+naDbUeE7EhGVQod0WVtCPIC7/5b+Nk2aDobBLmgoAVg5tRV0q+eT5YjuJ3oO9u
         3Xysc513TrPkrTxi3UwWEEoZekOV8eVDoLHzBMp62wlqC8h9dfIWvAvfJTvLFFcG4ALb
         ZGknN/Kh6PRNDzGya/RrGloAJOpkhDE7P4Sa2i04URV7PvejVcpaku7dktVsshH5C30E
         Dqqw==
X-Forwarded-Encrypted: i=1; AL+hErEuEel+3RZzBzjABroQp5WwBQrAnhvfdBOesK4oPsRm1Mbe73p0Qm374LZwabWADLKTvGl2iYspPmuQgMymTyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOSkZVjEIJ4XH/U9nPuyNn10wvl0azgY95OOVFbP5ZL/15Gk1S
	/pf1tpE91bY5HQjFJeayjypq8BuPHrcI4ApENZjQW9U6+uhh7b5uIzUa
X-Gm-Gg: AZFdTZe0ZSPabMOTyfY4p0K1QMsLmoIEvw4KysKJYmsPy5J+GzP/lV6fIS+JYX5Dh1S
	IwPHihzX0W2AutMpCevBtBz2P9A+GlltnJm88KjE8lGjfhu3yFE6DmMgaygC1aLFZ6UXHWY/caJ
	mu/Z0GZdUAK6TE8PaZrTaScOmaN3dpxETYaM578qY6oAmLDDcoUTZ95C3MODRgn4Nchq/4H50rJ
	xGeROwQt/ZoRqjO5IY1qW1AVI8dj5rISoHlcvQ5U4daYntlk7x+oJ6x+ejTJncA2OFZVemMZoh0
	nu30moqwnbZJaQ85z0xEgeOhNYgegnC3XXc5mtA8RfL+YdfRGRTHewFoiaNz0IT6frizRz+b/xg
	9ZJaHItCc3zuYbrPvQjWK+te+48xLl1TAhSa0Iyzab0/sB3Lb2nHJrjtjUi0/5K5ljUfP/co02P
	N7NOQYO4YfTF7RWP+WgRg0SXKaHvtwqB/w8Yt4MBj2fVS7G0Kqyr2UkmT4tSjHch8ZaGYdwqf42
	zqiOcTQ1xAJFC5aQZaIx4nDzuC9hc0VRhSEWPhbuABPeD0QYMWKxJmUPgJsxAEbCMfo7TiDcLAW
	ma90tuBjMVK2qqE=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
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
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 
