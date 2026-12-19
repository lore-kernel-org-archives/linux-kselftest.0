Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797690403;
	b=H08FapF4F6dlKICV3aKwNanEKD1gy4Mk30OtJIxrXmyWAYv6UQNogPrhqWhEsHKf4o4c
	 0VwQWVatxqDcfme2IGoZ9QRyUc/o5WoHN0bf/cJajXH4YlvoOVKLxpUVPbgkhA1k63NwV
	 SfghoZLElPOwpY2kRIIK+YrBsriiOtUn8UidzXpO6gddo5NT/LJ53VTK5mzU89ZlWCk+C
	 33wiEt7IncQGDNfPFQE3SWjeohxXE4yBB13ndLPYWjAm4riVT4SIFhFDjztcidpiskXYu
	 kkw40rtgZIpdY9HNiQlaGhG4o7tWxw41n/b5DPJD5SjeJYyPO6E/zZSNcSeJjJf9x+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
	b=0VAHeX1ONAYGAtbkLJoCWT7M1aflCxP6LVaAVeCeIrHsTkxe/DKrg3YjW4aVcVIgfMsc
	 ZflX+5mMbLb0n2aYx/pb5E+/k/DBuinIcJLZgUNvxO1PIOBUkmi0w5ES1NPfriHSiNorj
	 o/i3g6To4D1jee73vL5xHhkc9KOj6OMhxx+53N3u05rkb9FGtwKfp+GttC5cdjz9vVvka
	 Q5FFiJxeVEoAAsH3igk9YzG9HdEoJT0yd3LAt4qv+Cr2KlmSByihbmExERbbMJJr3f+i8
	 FpOMkn3ik3gCK9HlpOygZKc6175wY8NMHXh9HewxICZhXtOGbAsaXf8ZiMW9F2S3fQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F976606A333
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 14:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F976606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4877837890fso1701557fac.2
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 06:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690402; cv=none;
        d=google.com; s=arc-20260327;
        b=lwUwqYPffcpMxplOzX/Rx5AXAyhAMhdonJxbj2xcwXvaFIjbzP9qNt2wbeAPROfjAA
         lGqiMGUGjEYE0yaG087wdvtQVBakRk1+NwsepaS1S3xmoC6MbWN/5sXloqi4wCgO4rx3
         K1dwGlXtwrQELQwT5chBffxyROyqMAQ+yoo2VeTndVrtTZ0bUY5BEwBY9lDT0W7td3/8
         17x/WCk8+ox46W5UMgk7iLrgUWeBGdSiE6E7Zh8xNcn1RoL3y9lyXAhfQNsPLGnrYP0x
         Otu4zpOZg2Q25FFNAYXMWM8iZS8heIRALjsAGqlwcVJCt2OXg0PbV/tT1N1D9ZOIiNFG
         qi4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        fh=4pSuiJWwI87yxK2JtmlIyGPpS4dhOp6Cv//DAD2e/rA=;
        b=pqA1LhLD2QXO+MG60WIH0pVDTrq3ycXObd1TFnYwbY9RexcBsGz9+JuSAh61mP2nme
         pOtMkDjjUEEN050p7NtwQractQg9+RMa65Ifafrv6m7GLAXOk/qfajk6NSmcopcS4reT
         ugghnEYXoeJ0rnDv50uwCWlzLTZuOxj0eMpQc4kuRGr4ixssJYVdmJGJHrO1d+oGtiAQ
         51Zm/8xP9Fy2ijgtdUPj+1t239asrDbipK1efi1kFrKsrcqNuiVQpQiqfuKi5/rUNQsA
         qIo4jGJfBfxxD4HTBGLL4ycm8CS8/vzrTFhCfThdnmbyyTmPxvoVwH7dBpPvYXYJB5YF
         0smQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690402; x=1798295202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=EYyFw7wsx6OW+ziG5Zu7Np+ZiAGFZN7VkhczDxqD6hmeCf7kR6kvxOtBsZNxegqN0P
         aC0i747L+5pIIZTbHthAdThCvFQhElnpbqfpdozKGhGCzmvk5Ue58b+B0d7VYTp9x3My
         LoZfDjZ/vqGfO+V/2Qvr1glLl6E0s7yP7blK+70AP+BYhyKCx5kk7Sn+74EOr073nV7L
         cLujk9IkFRsUD/D4YJKP1cVnufHQtsuZMUeX7ALiH7ohx5Cvr//rH6CwBNzLmrpyn9cc
         C/fQQciYtNO7IxT+QZiX9/g69mKbETL6RgMnnRCJ2BJHVImbbIoAd1dvKVQmylU7BvA4
         vfyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690402; x=1798295202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=SWoQjVhMzIuQIGDbWNQ7mfCi3pnd4Gb/xHWUAxkbkPY+mctTabgPWO/QvVJ+gRaYLd
         6a50qNkSiv49ORtn5xq+5WI5hMN0PXXsr5L7FIVS/pObDh0fHkgtbQZkJsq9YjPE329R
         TgZcWVR4oqXAk3NQacDPGvqFMZWtJDDhqbnyt4sGml39V52mAeGgJ75p1/eDenN4rung
         aFJUZChGXF/i9LpCpzMhyAMkJfFX2hFG+tE8UUDVOMGLxwNxDnMVSEQXbx+sZ7tyFPR/
         Iz3wwXp3qLls7st5A+0mCYvWfG2yn0cxEpcHVn7IH9RvzjDIdBGGiI9wD1mS2WNh5z/S
         KZQQ==
X-Forwarded-Encrypted: i=1; AL+hErGaT+0hVuwVJEgGqE+nFEFBkKICY4hz3RZzSDRgKM5RKEsacC6DuiuLw1XBLGUBGoBKlkAvUVdZozvK4CkxS6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3jrIFHEEJJV9LwdPC/XFU3Xhtvq0e49UJCF481+pgncxCQznN
	PPlm03l2Qp7TlHdBtElO9/T0vZP82jIs6B76l27SgsvBIwyL7/Br89RYRB/AubV3FHrKGlawqYU
	dPmj0A/N1IQWUv5YF2usWcI90aZV61ho=
X-Gm-Gg: AZFdTZeJAMIxr4nEiYMEQvGSArhDMDtFCl+TcAIZguTltRXZlIrLY1R4enLtDw8w9qR
	/CaPouMnk4GxbXLvVOxIsoGhcH1CbyYRfrh1wDowXy0OyXuH82w2bj5g4chMeEKjWzBbnhs/AK3
	Z4LKgz09mo8TsXJAoyB0Pf/6N9NHU9LJlGgt/LMRx7K8WWcKZUoInSzucHcyXI1OtJ1gn5hw1Tr
	XHqa+iaenMsLl41UKwK1uWxtprTBj4uw1288Cmy9g/ndI/mwQ0xzTY/DiuHpjg5TiApnN62h4LL
	oMd3U0LsreD0ALBLQerLKimcLZAra2HW6LHKrCnKXBphH4iZAFsjPQiS4hMJQ9nHN6VAMS0GYo+
	kLFzneslYX4jAnCKizpUH7ZR9wcQ5FfAmQYV50588wS28+6SXwU+dWK1B9H5x
X-Received: by 2002:a05:6809:20c:20b0:57e:78df:c210 with SMTP id
 5614622812f47-585429f24b7mr1014810b6e.29.1797690402145; Sat, 19 Dec 2026
 06:26:42 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796862702.git.chris@chrisdown.name> <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 19 Dec 2026 06:26:27 -0800
X-Gm-Features: Aa3M54oF53VOT94qogUKbY8b1PyMaclSa4TflS0HHn0lBwsuB_TVCv24L1K6SAs
Message-ID: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Kees Cook <kees@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-mm@kvack.org, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:33=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
> as the vDSO, when they are created. These are read-only or execute-only
> mappings which every process trusts, so sealing them means that a memory
> corruption bug which can pass a bad pointer to mprotect(), mremap() or
> munmap() can't be used to make them writable, or to move or replace
> them.
>
> However, sealing can only be chosen at build time, and it breaks
> software which moves or modifies these mappings. This is not ideal,
> since hosts which want sealing and hosts which run such software then
> can't share a kernel.
>
> For example, at Meta, we build sealing into the kernel for our VM hosts,
> and we'd like it on as much of the rest of the fleet as possible. The
> problem is that the rest of the fleet also runs things which it breaks.
> As one example among many, Reverie (which our deterministic execution
> tool, Hermit, is built on) patches the vDSO of the processes it traces
> by injecting an mprotect() [0]. So right now the hosts which want
> sealing need their own kernel image, and this option is one of the
> things which forces that.
>
> So, to improve this, let's add no_mseal_sys_mappings. That way one
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy, keep sealing o=
n
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.

If CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy defaults to enabled at boot (with only
an opt-out via no_mseal_sys_mappings), major distributions will not be
able to enable it in their kernels, because they can't break existing
userspace tools (CRIU, gVisor, UML, rr, etc.).

I think you need to add another config option to specify whether sysmap
sealing is enabled or disabled by default. The default value of this
option should be 'n'. In that case, we could even change the default for
CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.

no_mseal_sys_mapping should be converted to a boolean option
mseal_sys_mapping=3D[yn].

Thanks,
Andrei
