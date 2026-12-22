Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966140;
	b=R4G6Cls1R5z4uPlJrrOSfbYPNPDPc8yWQWvIM3dnxuadyStAzJ7HqDUrldUlFfzkHDrh
	 kGZfDuyIt6k3wkfF0lvCGcgEMgCL00JngftWm0K1d+OEE8zWrMPH3/x/loU53vqC0cOVt
	 KvTmBEdCYGb3nSnQ4U3YxhYGHTpoWeXyT94wuSr84YaG8rQ0+h1IkfI9109MHV7fleMSj
	 oWRdz8yl5/ptYPsCcYuy8MGvfnGacBDTz66dKYtqQh7BF9DbXzdgNyL6E9+Wtexk/Xcb0
	 fWSzWnyU0ydP58J+YkG9EVRkrCZ6NaBZ0RhZdR6lZdqpc87R0uzkVJT5iaOsyEdIODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
	b=fu4rdZvqzlwbS/C3osdZLzIPqWIApMX2HnqmQf7ESfSTysUhluS8wxnXYa6+QBjL9Gvs
	 N/L/60GApGH9g/v5PvTJuaxAJsabd+l9Cdr6Mn9wk3hqMJrs1ozEqgG2nozR8BKkDjV3N
	 P4PuaYMCClONY1F6sVBsEN9Uxa+YKNv8s68tJJs8pYrVe1vfm6Y9ZZC6QOIWIy05RMzy+
	 LAiGCuWGdlwpPl2ppwPYCwE4sLe6Yxr2ceVxQbem77dmIyZSgNcyNSix8OkhXxyoxecwz
	 1wUSWWRS1WCwYyrcsLZUCtk70NXzxrQwZ2NfbGVe4eeoPBgQg29Gv7/xLlUT8ENgQ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="JxYzm/OQ";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2344606A33F
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2344606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JxYzm/OQ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so736795f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 11:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966138; x=1798570938; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=JxYzm/OQ7r1QDIHPuCgw/Q4ROtbixAvb7AbgoUKHpjl8NATovvBLiPCKeYZUTzi1mh
         NpQFJoeRyVmOMzna5Y4wPjml3mXLtW+zyizy2dP2h4+oUwMs1khBjcn70z3s00hfKVf0
         l8gPpghswximEcedhXDpdVhr8FeYuERrOPT/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966138; x=1798570938;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=YSg1thW52tRHdKxCbIk9NkcVJfR/xWETSPwEUHnzjvrg/shbfQHt+0QGyMVGCsbfmr
         HMMpetBOMUCNIYZIzilYf8VFwPMOFhwRchH/wClPbFjzbXfrzu6AK0sg+VjzfeKcI57k
         iU2XhYsyo/e7GurfGSD57IV+aV7oFPIX3ketA7gpGq9kYvkicJQ0GJTGpcamNxIo0eg2
         JWdwMjtAI3jzJUwF9Uu/Krzi6vA/e0x52NHAWSFEkCDw2x9vz+Y5y3A2gkT1Pq8Ikogy
         qME+EDLssk0449TuplPpZ7xwXiMTLQhhvNEJFdo3HorjjTsNkVPtMjQI5K8e7G1A1drk
         91yQ==
X-Forwarded-Encrypted: i=1; AL+hErEo5TO6jj+he9OQA5DwwKygozenZlVD30rU6a+BVhxY+33USqqMn9jNSayRzXocQqzVg2a9shwx9bcC17jcyFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuABfps8iAhuAfAzdXZQV5GvahDWr6zc3ABpAVysJSn59+T5sT
	wFH8b3kap0anJaZKcMPd/n7JZ9DP2lkwDrI4urkX84k8OZXH6f1n+3IlPW6YfdN3Wrh5QVCXCXv
	ImxbopJw=
X-Gm-Gg: AZFdTZe9xNDjsBlxWTIQOJts+nTGLPysRSpuF2633x8IrpLDlWGNAjM9jv4rnkDoMNK
	TwZCtEuyjTerwbkrJp+kHbtvWJ9eVA6mWk6tDKEgHbXF89wxinDpHwRQNNT7wIhl6vWu+EzXnWf
	1lIzw43ogD1MAnwTwCOR8zarqvuI9RwuGvr8Wad8sVQEFN3S/rynPcRsuONuNfPIsjgBxspr3UT
	yHBd5URCvOdImei6C+J1aVXg8PPPLi+Hs6MCiZU8hsIGkCPUljHBqpxh6gdummSHK6SK3D6m6WV
	jZMy7zRL01gi+y5FdXCX3HhqcFi0IwcaMv9195CzRg19ToCGmZmDZLFN5TXGIXQSrx0W2IGTl3m
	qZDUAlyMvDGxARv1vaRE82A4kh/37izble70kSZv+BH9/aKmeUJxRrKlDk2YAZfVTiM0WY3iCH4
	H8KMkRSn85Wb+etzuBoJ5MBTuFMeCCnaj8ziCD70JxAWqQmZdZh24IdwZxbbyvL/ssegtldOp1P
	yfsL/zRgz1VyDteQDCr7uA1HolSDI29iOS/OrUBls0TyZO7KARXY4aWqUmKqP98j+sgRv9n5nGV
	9FcA7kO3YAy1xWOWOLp6eeBOJYH6Fs+9VlUM0He2gje/4RWum/Ji4h0RlHRpuwQR2uGn/4eqmgv
	ciDy7qlp5qOYL1SQVll2Az7qzqNdyPIVfkHLJSbLcvu5fOdDVHcQWOMHNXt5x/FJdfdW0m/ZanU
	HPocydol8u0F58BQ8z6OKxn1sKKWwO/YNhr/O6rAAys2bLYm98USSX1QLGrNmsFKQbXAc1sg0Be
	CcYJsco1gDI
X-Received: by 2002:a05:6000:2ac8:b0:4ee:af0c:4239 with SMTP id ffacd0b85a97d-4effbcc9060mr3961361f8f.33.1797966138309;
        Tue, 22 Dec 2026 11:02:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm26453607f8f.40.2026.12.22.11.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:17 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:15 +0000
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
Subject: Re: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
Message-ID: <ayrJNwdvEp2YwKsM@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.3863805247396681837.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.3863805247396681837.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Worth also retrieving MFD_RETRIEVED_TOKEN a second time (checking
>files/retrieved stays 2) and calling luo_session_retrieve_fd() with an
>unknown token (expecting -ENOENT and files/failed staying 0), to cover
>both cases documented in patch 3.

Good idea, I'll add both.

>Calling read_luo() before luo_test() fails instead of skipping when LUO
>is disabled (or /sys is unavailable). Save any open error here and check
>it in stage 1/2 (skip if /sys/kernel is missing, fail otherwise).

Whoops, yes. I'll fix that in v4.

>With the patch 3 change, please also snapshot sessions/count and
>files/count here and check they are 0/0 in stage 1 and 3/4 before open
>in stage 2.

Will do.

Thanks!

Chris
