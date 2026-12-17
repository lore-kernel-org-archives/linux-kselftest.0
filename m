Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511412;
	b=pw5pRKqJsSIPj8+3BmlCFdqQecenH0oaR8dCxG9V1pNgTaomxuTRw+5+2YVjHk2Z+7Lg
	 0DzUOS4ubNUwTtnn5HQ+4c98o9lwbYFaA2jjxm2pztC9t3rfVnaIDSMUuhA226ZaEHapm
	 NM8Dsp6ErjHC98KTEgpx3jOTY82bPsDOKtuzfIEqcIFB/CQWlE13miy6p1qed6div1Y+i
	 cl8U/ysWZ7IRW+PWnIo3kdy5VzrOORlUMOTjsxRhMAUFApsiVO9h1T5FaIkrDRZU+1OZH
	 JbbTWX3RaD080tok+OtTgBN+z8A9O+V8tsQFr/mJ65XzCCZ1zpEUfyYGK+gZRlTtaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
	b=bLZUazxutfdIWW78V5L3z81YWow6uRRlSJ+XOVpCqmjwv4DCMsjuBguVaNvZo+la+oOY
	 Lq2J4jHCeNm3Sk01ytoFOl5skyeHLcK0pln5X2sR6/3M+XUuDvKQCf2sofLFz6gA9d7/c
	 sQg+GfsV0bQD1n/JD5oTA5YmvWizeQ0gpoZ/Bm8vA5eVAkLjZNZ/nu47i5HPHiiXH4iAt
	 TdUFOVDA93HB5ILDmTIba13teULCgNblT4Mkys2/ESmCHIKz0YvGtwOvn8kS+8DdRJjHw
	 4Hf+xA3zFw8Y2bSnUaGS5lUc73BA6wRIQ4w9/OJKUxgQvSQ+0/7S8U/mQfmHl1uqS+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qp+kN0cc;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A52606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A52606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qp+kN0cc
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9215934a14cso7340656d6.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 04:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511411; x=1798116211; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
        b=Qp+kN0ccB/zP9Lp0NlrLW3CwDtU9XDfv1vh4cmwgEZbODFsbuZ9R78qKN/O7ELL1ih
         1E9lmrHxK0ojvLR2yCJZaHtTfxdWEVAyTlXlpt4e24eS8kQgW+gMZVaQpoccB30b4orJ
         9zGL0Sf3hJG9xAR6rNKcXeWyy1R3YgJuoZ51MxezcYYgZ3kpkpxL3QCW+HDgeYFhDMfk
         WxbHP41q0ohwfD18yfdbvy44UMaiDGrKy1+gywHQbqWJ8Q+Kz5il3Ta1p59/+oTQQp3a
         3Ue+f4zV+dr09Qmq0o7Oe5ajOM+aOR/d3ZiWkIDTV/YVDbfjq9btu1gZF8iBH0DPZfxt
         TbFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511411; x=1798116211;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
        b=LPdi+XOBRxvuMYJwf7T67V6PATxVh5R9CB80hiAJjd77BJ21qNvgZtA4M1yPzqaNzA
         ZyHUypUeBVzJDvbN/6q6O59Teau+C1pgoRHuIwoUv3u4GEbHi5GzXQeWhHe5IAieobe5
         wIQOvfIPP9ZZpqt9OpYlqiWQ+9o3XH/W62JjPZhPSgKBEr8eDhsJoDVhlqgDrKY4Jftx
         S6kriEANS7HPa2+fkq4RXI2ku7HJHOvz5Cr6C5mDYcnC1GyFzx/BDL9ooTvJV8Aqhl1D
         IYBWu7NaD7sGSojBP3Zh4ootxLddA/gSU5R/FXtohx4P+f4BFsTgMvg4KDi9Ovd/lpk4
         DZ1g==
X-Forwarded-Encrypted: i=1; AL+hErFeYGtYsQp3zJoKu73uLBZ+TLOFtWhHIVvC7a2bawW58XVHUVZNQT4ZcBE60xNhgVg5pUtKG4SiXVf9Xl3OFGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+5vIpPKuD9TKbQlRWOVFyNpxwEJ9QW0CQSigLZfIpDKkOL7nv
	6WsJ6p3h2mCVQyya32wYhxvhF18BqJQF4DyonLqsvamuR1XMEJqdnPd9
X-Gm-Gg: AZFdTZevoiRra5LqSbTmU1RdqJ8MrbQjD4vgsgnVIg7vdtl151ezQ+MuGAgV0RPKjkG
	3xbDYkdi88m7euY/k9jaMp4q3DCIZ1GPXySyxurDNX65hHZ/70Bx6xWeB9Vjr0I5i2bmvMq6zGe
	yVMTmyqGxDKW1naZ5zs30kvfN7VmRAGr+A0Ob5jdgEUg5DJ63i3t4fNWdwA6sIzKBNDAiDwTKcF
	iLNRErDXcaWUy+ly8/t7NhMjdJDnOdX+Nc4YSNCxMgSPuWZ4vYu7nfsiVFXAj5pmzOIr5PA8lCI
	+xAIw/RLgRefFoayuFH864ScQpWnIvw3DIvHAeWcxLjknQWh1YXcYDcGfn2ZjWohy5J+5/2fqGV
	WUs5+fg73aBl0ckwsHRNoCROZKWQX4VfpMXzSXczl6Z8jFlAfy+IQisZ2MkAHy0jv0qeGBQXpf9
	Rp8t3gIWjzERfWpFnZIyqgFxyfZqrETq0uB42iVtdwj+Dl27N11syjjhV5IQWN2XtKu+52LbIbm
	yZpe7lka9DvThFli6CzvhDYvxLPmPEL/QZLqNTgt+MlvMpqOrFRPM+p9CF5rLlM4ESE1oFSIVXg
	5NAs8W4X3maNvs3RJcPNjfQWXQAE3Bc7CJKtxP+W5v1QkJ+clUn9RnqVxpa6X8lr47jWFo8pS3T
	MKLo5uFAVvDwmvqj6qyFpaFzYkMs=
X-Received: by 2002:a05:6214:e85:b0:923:c228:f9b5 with SMTP id 6a1803df08f44-9245335e902mr31112156d6.10.1797511410899;
        Thu, 17 Dec 2026 04:43:30 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm43233406d6.26.2026.12.17.04.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:43:30 -0800 (PST)
Date: Thu, 17 Dec 2026 04:43:29 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 2/6] mm/mempolicy: preserve the user mask when rebinding
 preferred policies
Message-ID: <20261217124227.500509-11-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:38AM -0500, Gregory Price (Meta) wrote:
> After cpuset.mems changes, get_mempolicy() returns the cpuset mask
> instead of the application's saved mask for MPOL_PREFERRED and
> MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
> Rebinding overwrites the union containing that saved mask.

Wow, compared to the other fixes this ones seems to be pretty easy to
reproduce and also dangerous.

> Update the cpuset snapshot only for policies that store one, preserving
> the user mask and the existing preferred-placement hints.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-d2dfc928-c826-4137-bdde-085c94c24f79
> Fixes: 7858d7bca7fb ("mm/mempolicy: don't handle MPOL_LOCAL like a fake MPOL_PREFERRED policy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

I reproduced this in a VM and verified that the fix works.
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 3e751ebe1337..a126c3292727 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -549,7 +549,8 @@ static void mpol_rebind_nodemask(struct mempolicy *pol, const nodemask_t *nodes)
>  static void mpol_rebind_preferred(struct mempolicy *pol,
>  						const nodemask_t *nodes)
>  {
> -	pol->w.cpuset_mems_allowed = *nodes;
> +	if (!mpol_store_user_nodemask(pol))
> +		pol->w.cpuset_mems_allowed = *nodes;
>  }
>  
>  /*
> 
> -- 
> 2.56.1
> 
