Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782779;
	b=j+mX4qG9/zNCa4A9YvIzibk+9DD/AGPGqZipkQsw7imNhIDU+qwghYD7jhg2a61fhb/4
	 aofGvJMU6vIxRaHkD0xPDzXUFuioYpCO3rNLDWZmsce03wPBEP3jxH4rv6Y8K5LBN+lMx
	 aA98jcTGeRoRy2ftRY1NBjBMZY8d1C2hG7cH1/WxVusMfxnqDE+QWn2bMlxlVTo3yD6Y4
	 EgPi+vFlwe4Nd39sOvtPhgn5AxwNTM7eCtpwKcIYzgAvo6o08Si0I8Hsi39Vcx4T6tIW0
	 xBfk9CdRF0uQ3nJHjcW2TdVKEGfE3IvgXFhpGqyDS6VesVJlbG/IpM+t0ZFZTR36jig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
	b=iZzzDQPI1i8H3cz1cWbei6IF4LW+J/p1lUtws1oNUWykV4HviCmGPQUYjNosyRGiZa+y
	 oXp0lSBSulQXd5WkcQgsD14vUdPhuLbRulq2Lg71n/+Z+BtxlfS8UQxxEUWFldo4bSYUJ
	 SofPCZs4ITXbMlJSoYjdDXrGHQillSKOXVz+81UGWp3wrFGthZ2KUlENS2DKCELUhKLOB
	 LlBl63UB/heBA3b5q/j5hRpDLeYCMSaorcwuhi+3BEsXilBTh6YkXUEBmU1wwLHWwfu0s
	 xows1pKbEs7HHglZgnB9enLburoc3K/IZmoZ4dM2wUUzG4/JE+fzRq6/nJETrQy3FtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E45606A336
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E45606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26880285e9.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=en8Wwtr3hJGFsj5RIoWTwy1ALOac6LHgPrf1l1U5Swyasp3PmmYK5VhuwJzc0btsSy
         GBTMjC8Y23Iwlcymoin4TkEN+uG0yyqXDQMwn2dlxpyKFCOgqbLfccm0s9W60DcKWm8E
         ZB0HbrRAM/Uuw7hu7hlmeoZcZDoy7tWoR1p6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=T1GehNp9AXRf5r4EH/roFOxZC88rVPZADvNpQRd//eHNVELYgS1z1pMFgM/OFwpeBB
         2RGZBZb2kiUtJZJAmdMtlZBYSQ45rlPA/hBsW0pGtjFQbgGUMuDEAkp37muvWYvjYfsx
         IwlRC6lV/cz2K5q8pAFZpHOWxvu3MIg96YKrHij/qZAZ93pmLg1g8SDv976SrPm6sazH
         Wavh5J0cZ1rT4M7m5quwx8luFmgNgsvbvSVN4+o0mlRHIjJAee4Zj/mFVv26t0Z8OOa0
         IhJpkm/u7DXFU19kGQD/onL9PvJvqN7azfRxXbyKszR9kD5GdzlolcnWLKV0eI8xqE/q
         kYWA==
X-Forwarded-Encrypted: i=1; AL+hErH/AtF+AROBCNe83KJEYtv+9XPXSYnoOpx0Ss7Ba4K0/YkmTHewTYQmDZpPfAxL06qo2Du2bZfd3eJD+gO0+hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7b/YKEA7sWWIOj43NNoUnbbe427yTAhQmo/L/wNGDlAIXaHwZ
	xwX/qZ5jLpCn+g11VThYETKKtXfe96gsDeYH6hjGbrYBInwYmE3MKAKR9MdXHgi9eCY=
X-Gm-Gg: AZFdTZdvL/pQqQdBclQUMrs09nQvkjAGGgWn8Bh9OzG4yh0mB1HJ4CqxXdSbe0m+Txa
	Kd9wG8DwZ3i9adRCWc5oPWuMAw1VttspfoSfYA95vCNGnb+R5OLSO4NkFhndOElyGvw+GvJz+AE
	H/VITXWfxVSNWUceNOqUGfXWUbhduGeNW2jHBXZ5qbjruM7V6Xr4AH5LwCEingzPRE33GdCVCAj
	j4px2V+lAWHpaWG3lkS+W0KC7NlH96t1TZcaS+sUw90DKPNbmrqlixqPhRguQ7usfoOcPw2Hoe2
	u0C+YQMN8afZflI008P+YQHVqDs2XMeAZrvsJ7PpVjcg8DxGdtv133mviH9ejsXb5iHmf1koID0
	GYXxMNC1NdUmVSEvL+7sgXvueNiFlUdGM29aLr4g4R5Inx6B596KPGETJTvs7LrTwHvE9RHvWt+
	BWOvYDQuHld4DCT1k77Yp+ARRE+SWZNR5m0Wlx9CWwUOQh7wy9hn+j7ATx/tOJDyc8AF2DXkaoA
	NCU5lcLQD18qDKqk8o70MLXK2R8IV2xA+eIUbCs5O7D6CCkLW6a9Loc1yoRZuBqPqEjA3JTDoin
	ZAkLUzTrqd4XSY4SBLMIJDntvoEgsxQL8bJHz7vWG4IVrex51AiPAz8naqGrzdbx/NFoZYKU2CZ
	OzzGFety6+w/+HYzDbHWdzA2i5LAZlo+e9uT5LZ+ruzwz6UpNWqi3Dyvv7ufV3cm0z3ZT2TOZ6s
	vr/8ZHFbgmOrfdsEldOOXs0oKgjy0oAfiSNGAO0TXFrHgHa/kXcNKLgZ3LdiRr0rx7qzh1LXYqD
	SOSuL0wb9lpVFIwiO8iUtW4E5yjJ9TrPvxH08bAN34scP9f49aGQcaPMzcd4pZL
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris
