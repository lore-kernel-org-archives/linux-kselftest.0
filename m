Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778614;
	b=nnnBjaa2iSJYvEsSrQXa0emvhy3PyYab/N6Sad5K182PxPGHB8HVBPYm6mqeNXePrQPG
	 lxABAburJP4OA/a19uFsUT/tbg1x52mibVywrcxfxc/pjjtTfhaWhv3T5G3OUPcoISVOY
	 fnqJYM0CNq755C42/rpemdQBCFm40+Mts0isAzFtqKHbKfDFqfTCsYDuVf752OM7gHj2a
	 3b9QYz2e3LoZRVcm4Ge+L29VsTOniFJNoE7TF7TtqtxvmZf4HxrqAnNkXC3RI+7f2j8ST
	 GkjznjfDM+HvglIQ++LSEYE0pEnpNaXYv4JXMEAJOmo9PLYBLGJH58KluHhDN7wm9RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
	b=LytIFezLUhNnjdfMRizmaO8UUrmAdQKVJBt9ef0kwPxRjfOoAiEIXHgyiO8q3DQ2fypP
	 I/EeNbQ7LJnfw4JLIVyPlRAcH8vyR0uCwWzZ91VgmRDF9dZ9uRzR7WeeBqMK9IuybarNy
	 QdgsvJ1OzQP2wqD5/DW1rgmqQWUbm4/vWDNuyEl3/69L7jjTfVTv0A5a9lF+FGlQOTtbB
	 eewTYcWHUqDq1pmYS2fQJuOSLxtxygiTKixRTOjSphJWKlBnKa78S3ckkzFY1U1ATVGUi
	 n81bTN1AX/qhMnwy7VWYv6Dh8K91loDYjmtg72IWUDku8QqWGcG/frajqxhkfFIfNzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CFXv7+WL;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F5B606A6B1
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 01:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F5B606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CFXv7+WL
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d543b6b6so3045737b3.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 17:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778613; x=1797383413; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
        b=CFXv7+WLbhnEQzzEvTwIXz5UJU9vAbzL9i6EJOhJ3Iw0PnhKpB/2YPU3hju0d1tuY4
         msEt65mVfrTadm/qbgIaHdgCHtTdFYZyj+e7rn30c8v35E0gN+6MlLVpyevQ8gk2fT9T
         s2QKOU0W2neo4RRFv+L6pS22GQh4alnWrAWUs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778613; x=1797383413;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
        b=EFYOWJQPFKlbL0b9L/BbWmkPuPof/TLUplkT33AucgjXmN+nGnhwYNULxsoGYEI8Fj
         zzgAP/doA6IeOPMUlqqybyrOG6xXpGg80oepRrbjvdF6MpZD1peoZ+XFZk5caSz339FT
         nFqyfjm0LifYfDzhNiL5aUZyEEqnOL7JBZP6P6qXzUIFItfbx9sqTCKVV6U9dzpl+DbU
         s3/HbQi0bbOlnJ29pO49T70yhxuVj0NbXZ4C6Y//qKOXcHHWbhQP4T8yXZHEulpNrmlc
         6aJOmkGqoOuzSJk+xNweiwglYX86GYCUrZZhwXUn1u3vou8NZ6o2McLU2g/gaUE3eL3c
         qezQ==
X-Forwarded-Encrypted: i=1; AL+hErFskiynOdUYAWEPuTUhtcn+Vj0WszAEl/9kJaunAGosh3cK0hAoQP73DEzTECsSSs5/IXWoA9f2qihsS9/HIuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA8P1bChqMB1yTixzHVjic8qlyP0ezUUzAnr9a2BCWdmpAhUsM
	PsCZpXjqDRZisph1HHXwVw/n06eydWqNccaov4autBzpIWjE3rt8Hc7T2KAwHQosDEA=
X-Gm-Gg: AZFdTZd/fsEtDOs7ot/32NEugZW3PsSUxEXIPHRbM3NdIcZRKF2sTh8CuQQlMbGKTvw
	7449fvw/LsI2T8yd0k0YcD9nh4ywTfphLV/Nz8WFKddEGa9drMdwR6xPu1B/bH0Tf78jzx8v+w4
	d4IuZqgMIozorD7+X9B+0SeSwuLZCeFu6CyaOcYxiWNjN4Wvtk3srWPndJdsGehCraEpAtvf/Ft
	8ILaTbfSad5/+1w2z8pfWTWnBQapf6KKgX9KiC4IDi+GVFVb8qA/+aPd5jGNnAwL9LivkvyfGpp
	EVE9oayyNfRCtvJDli6Nqf+kP2c8C7/+ZT6IFtgP/plMSUg0I8coaaOH5tDRyub8gQSSoMGIMdh
	XzYFRw6PC56MAbMx9/jKQZOgEoSBk3l3S1d8V6G6oXB4WmU4eimxjW2sB7azBXOpnDsD0OEZPMW
	nCRI+l3YcbDOBErOINReh0R8zsK2j0sO4i2naq6M5aPrSZS1x7pe4+fPcLEoX986GreSJJNaYjr
	c8I6WtMUAE2FTkcukA3o5+TmqCH8v3qhGEESs338QWOX2zM5bmJam/wFDWRjrNJ8mtpKrFsZ2/T
	ZGPeJA6TMJmMj8bRsYZIGxmyIWrNfjIWRfA1+dABN0K+2DA73WikQBiMOBxz2A43z122nIq0OsX
	BsUY3E3GJhND1wZZrqlV1t9c3yBSWAnDo4UIDXrHcHeFcNdxzNoetPTokMBvLhATEY4FA8rPaeW
	+3w6lRds1RA95x8iBydfQL8k/F7eEdef9QyOP4L8qBAyoVH83W0V+9AvdAwkkQrjtecBq5lhZn6
	ngOtAYlGnCv3geDikw=
X-Received: by 2002:a05:690c:e3c5:b0:8b4:c469:bfcc with SMTP id 00721157ae682-8b735b26885mr3593757b3.65.1796778612939;
        Tue, 08 Dec 2026 17:10:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm3589177b3.37.2026.12.08.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:12 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
In-Reply-To: <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
 <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
Message-ID: <axiqcjNaRWZNe49Z@chrisdown.name>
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

Hi Joshua,

Joshua Hahn writes:
>I also took a look at the history to see why we even had nr_kmem in the
>first place then. It seems like it comes from 5e8d35f849b1 ("mm:
>memcontrol: teach uncharge_list to deal with kmem pages"), and at that
>point page tables were batch-freed throgh release_pages() and could be
>batch uncharged.

Thanks for digging that up, and for the review!

>I left a comment on the Sashiko review, I think this is fine too.

Thanks, I agree with what you wrote there.

(For anyone following along, slab already behaves this way anyway. If I
free 100000 kmalloc-256 objects after removing the top-level cgroup they
were charged to, the root's counter keeps their pages, so there's nothing
new here.)

Thanks again for the review!

Chris
