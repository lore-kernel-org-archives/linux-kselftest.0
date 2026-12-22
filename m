Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966145;
	b=oSWx76BDKpsqIvqIth0OsbSNfsi3sHgcAn6prhs7mH341SZgGfIppuJwNcddd3O0/O6P
	 ghjvI7LMaV+sCZFXlFbui2Wo27M8kOYUm+QD5VdRw7DARqGd4TUDJc2t6rsDMctEQ/18w
	 5lK9N3yIzgm2GW2UcWGj3LUYkc7L3Rv3kdrHlFw1Di8O2ZyHCrA1d81GwmfLKKwz91Q5T
	 NRWyF/MjKtpORt4/KR06KmUBbjKdeSLfUSRnXynxHIFOAuWrzgvNo/Lf59Fjt5u5MHc7C
	 4lScM1F+zVYy1rVkNQkxW1YARfN+rDBCsC/yFGKbBYsCx7tdXZ4LLDf6S8Qe9LV1p0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
	b=3C8UgNy3HGwnUIaI6U/rM0rP86i04iuT5GKCpU50xZ4/NdzBGgUmRzAgFaY7lc2YDjP5
	 ZK6+eB6bcLSrt+hfXZnsQqWZ5BubgBRytV0HW1CPi+AmD7309Kmia88vQxsL4A09fa1cG
	 2IW4WZc4WSx/GM4XFqFw5Rg1xvQAZ485gZybGg1WLjSIwwCkHyEH2YtWD9JyTl6rDgBK/
	 ZJgzWsZPgLml7CzBLtwxcCJ4cod4M7d8VUlCZsKAXCYl1BpT+GO+jWX+O+gZ9JHov7BVF
	 1gmH33TVWY7mKFccdrQkO0YCijf1xcVwUIcC0chcERhaEzJNN/Vox0RXH/4pUQFi6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oBgbEdgq;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE86B606A687
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE86B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oBgbEdgq
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1025253f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966143; x=1798570943; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=oBgbEdgq+hy4nPpTdzB0pQ1wnBIY3ik0YvFrj9MQ+8deem1ih2h+mbhiyEZtnTqn8D
         jDn73d+aE20Dua4SR/M13e4DoOkfgxjLc8HLGdXWMvCh6qyuTkYG+pc22FCFc0qd1J+i
         hLetkJX+q4MhSESxt1NGLHUQkMxnXEvocEVmg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966143; x=1798570943;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=IntGYujECHHYcS56FeiD5IT97S+gwRJ3vVRQe0j2pzto218LRJbWdKwYS0RlDmY7+Q
         JPJCH0MHNSmwMmtqh18Z4q0O53X5gI0aSdNngfUqH0AOglz54xGCW27hzO8IXtQGn4Yz
         oVlZe9GtadM+luadRURjcYZo/ojQVriQd1hiTqFVowq7s465CSlzGDWSX2Uc1PIxd77T
         NDXDIHLAREcCSWHmszihMdKRdPCuNczTNoyRWaYH9cfFZVn/slhj2BXfu8Q23TguI3XT
         yfdX4WiAuni1hopCPib2BEqGimm46lTlJzOeYcQUcllm/+zaJ/54ZZOcm5hDQYAasPZI
         gUrA==
X-Forwarded-Encrypted: i=1; AL+hErG7kP48fSgDuL8j5ihu/drCefsOjYbKVhDdi+tbDGeOWpJEdtJc+AYoq7EMO9opxmoQaDlYHPGvEe1daMV/P58=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGVPmZHjrDaFqWIpkhuUSXzV6rkHbNiX33Tozkh9tgrZcYKB61
	8wOoy+a3W0wetBE6uLRbUtGVvjtVj9/P2YXBNnUAiw9HrY/tIiMbc0zcrQ1OTFtBH9w=
X-Gm-Gg: AZFdTZfn+QolhLGX38azB0nw29MfajhBGDdE8WBmwrt5ik3ca3ifgHlTEDQ6T+ykQnP
	wdExqqJJzc/9z7uj28MXjOWCnnyFnodWi46xbvevcmXyxgV7hDNgQq4iwLROepNEPdoxX4KpVY7
	zDyMakYRahXjhAGoiLQgJvQrc4utGjrNDX0mPOjpRQFXLsGn+4p+86f6XOx0l72xSM4VshY1goT
	fskbQ/Nu0z8Z90m390/JZkqLg0VEb484VfVCFxnBpkZ6Ez2w6M6554CupHz1TZdKVA6z9V6J/Rt
	grqR648vIlqZJCq9Lf1nrvSQLsnpMMUrR4tgs9PeRyqrXOu5Mxhhy8puBspP2cw8/ZV6DIlnVXw
	zvcaSkD57cvPQfX5rvK+28ZMX0nL62wY1MDoiuMJgC43ingtnPnWF28gK8ngtblOEoCCNcGo/QH
	T+V87m5zvv/zYi6IB5Ri9Sp/DnRqP38BdXRWwoYXBzhpiQlFV1ePCGPJaMg+UoGv4HefjgDc2W6
	52sRoB91AuCP6u/cBLHqUYlKw7XmgRoTtPyOYMrkEIEdJE1ugTjHvk+5tecgWUWKlV3I4w24/Mw
	NqdAO9UqEIsHJME6MW8M8jKIIYK/IbhhnqhiX3nODvkO9NGaqDg7tFDiU20+KxGhVZM/O6pycg3
	P4peuGnYROan8Iu6zePw6AUhNSVXbmQz9WLxFIqpyH7A78tPRxAQ5k1QZdtysAqMDCD312+k4jp
	ZC5RPKQHqDD5G9h2QAMLiJysJWzCaGmtjxrq9G7xIl9m85PqRoNwsXLkcwzn9hH40jc5MpaYk5U
	b2BFtft+S8v
X-Received: by 2002:a05:6000:268a:b0:4f1:3e58:85bf with SMTP id ffacd0b85a97d-4f13e5889ffmr598880f8f.3.1797966143018;
        Tue, 22 Dec 2026 11:02:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm26495880f8f.20.2026.12.22.11.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:21 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:20 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/8] kho: report how much handover memory is preserved
 and restored
Message-ID: <ayrJPIDSlTV9A3l-@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.12098689162788791039.b4-review@b4>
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
In-Reply-To: <179788894484.2551658.12098689162788791039.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>I would clarify that restored_size includes memory restored and freed,
>and that both are 0 if the handover failed before reserving memory.

Will do.

>Move this right after memblock_reserve() succeeds, since a failure in
>memblock_reserved_mark_noinit() leaves the range reserved in memblock.

Good point, I'll move it in v4.

Thanks for all of the reviews!

Chris
