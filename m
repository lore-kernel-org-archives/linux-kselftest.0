Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966136;
	b=oLNQobcQNdyBpFIWvDeEFtHLBPcmdvgKL2AZe4Vv4lgaEUMO1Lzl6Z8uAkUpFTIiCqhf
	 2EE+/abfga/CemWqBESSaCdCUVMiPHKPCK1PjivJNarcoyr2SXi+Kal7xcAsBbxq2T5cB
	 oXJEhkpA9qwC1KJYticwhLGfuo4hErzqlDr1lp1gf0OwpEB2HzhmM0zdLgM5dzxbmwLbB
	 xQ7kGlOTwDZ5WOPr9nskx5bmL+3eM9x30TLTp+VpVc5rmsdIKDnisbG+eOEnr5ch5bEl9
	 RUOb7671l2bl0gxyd/zBMpn7ha0Nz/34InRXB3GX2JcPWV99iLoxyBr4TnN2zJhxE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
	b=fqUWXvTx4z5p07oBXBxgpaWR0Ek2nPXLNYiqwmIzMoLxr9935f14TIv69cRr+6VmM4Hq
	 vRRZAXC0n9BSrJzHUmSJMsPyvRQvaLmzt2O84Yyh9I7Tepwrg8yaJtoqHQ5hkCLtiAyZ6
	 mSKXPOWqb/KWQPvkbDgmvsP8Ezln640fgWr87j80WGuxrblSzMmrnRPhu5R7aRXnWrTxG
	 V2Nb6zzvwzyb8P/N7RHMpqlp8jbPsY9W57wOuG9FwVIPhvZH8JmhI52YxlLcYz2WSXp6Z
	 4pXeSnCM6IQiFLiJn/BTcC6/9//IjQN8WG+mvj1Eip2yrqvtHK98DglbgsYb7DE0GeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rHLupOWs;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C3C606A336
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C3C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rHLupOWs
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efdb556955so573981f8f.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966134; x=1798570934; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=rHLupOWscK3M6NOlfvSmjphA3lXLm3vQKZ4hsYwo3TUfQJvhIG7lRxVUwirizW5qhH
         fquzt+Nt+pCuvdf8mN2ZjL4kZ3DRILczDFy7TeFbAoDxXeI6l4LC4TA/R9646MqeODdq
         c+gqhWJ2TkZg1rIqoW3vSDF6IJYSNoacdz8HA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966134; x=1798570934;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=ci2mMSbFoMW+VgqQcZOPvyD7fs00r2bMb4vdoMqJefUZoQjWaxCoQnqpmHVS4V4d0f
         S02c0/+kOtM00EEy1c+3/Lum89rlN/KdbJk2gS+UGKOGuRHavCjlZGQzboCot8GEt7bg
         uZ/8QPwfIx8Ub47nqvd/5MZaqfA4eZ5uSCQ6/xzLp/f5U0iT+fMFFL0egXjuUxP0VKzo
         +Tj2Y6Qds/74x1k3mxUCS6lDS6heJ79ghnz9zfa4iEMGrlJSeh6GX+d3NlLIhXGEfMSw
         LWLe1UKxKp6BYUI9tFNs/efze/DtUZf8EY9KRaazWXiYyR9T0Kv52cnbH48QzC28hido
         42fg==
X-Forwarded-Encrypted: i=1; AL+hErETIbQRK2GG2ZKBEhIgS1mkaHEI95vLJGVZwsVqCf126ZCGeJsC4rK7/1332+55iPbm1DKXXads4K7BQsCrycg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqj7NPMseInuaNkwN0CeeDJAMasPYXfk2WRVSxr1XTFItWUmTl
	s+ckwBhJ9yMWEoDuBhs/m/MSGn7v1nVqqJ9Ke2juy9esIM7rwDaVGeSHSvGc2t8d2SY=
X-Gm-Gg: AZFdTZed3EmXqzeecRo80HRnXFVpc8JckcE9V6RYkOXxRze6XTIJ9wYsc8FQ63LKdhS
	flEWmSDpUL97XB8/nJkslDn1XYaaDKZ8kphWNHjLTi9nU6VN9jIuA6Sq8KSb4eIfz8ekTlJz+bq
	Fg7Hr7vb1LkAZ/Bl2RuMrvmsHRWfDbIN2gO6Co3TsPHqEGhRxwurPf+bbpy6iVUeQuARdDlNcdd
	TIWJDSwryh2p70XiOfokei5KuAQx3Trafypp+XdqI9jaBQHhSybSPZxDjwmvJsgQ4tRzmrKOED2
	GHahHse4m8AGpsNOTBzO+c81nQQUlBnOHgTOHVUmpUWeh7HwgM4MbtFu4kKqNa3qlJHv6WBvfIJ
	dl+Ns+s1nGuKcJMXQE9HKhze3nROQrlJ5ydrK4HfPaAPXTIJHGzeg7N/bgN+gFYqxuy5LX7w5UN
	bwpmSvwhKAPFwKovCPbAGKQxZlCo+BPued3SiR+W4vQeBW4UKiLCrUXmTfNpD58VPlgKWMvigce
	f5zoEYBt0a4UmICpuUrys7nNO4nWCURqOcyczarFOzM3TEoEP+z5azyhLHeVXUyzsY5cG3I4Qwo
	PZo2mBcigNYiwjB+DSC8KCbbywgQTjYL0oi9K/HV4Sw0+z755AWs632QDfCw/kLPyetUPQURiO6
	0gLugdqcWOngwER9hgfqDgzRORBQisByY/F6hl+kIxe69iSxJcNVTNP0gMq5jAXYWQLJM0gGv2p
	Azo5xweSERaMkBt4T0p8ujOiYvXGZuUr+64l/o/exLt+/oAw3NEjeec8m7VPTMDVS3xLGhFLO0H
	8heazNc1CQ65w==
X-Received: by 2002:a5d:5f42:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4f00e1d930amr5284094f8f.48.1797966133754;
        Tue, 22 Dec 2026 11:02:13 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm15842459f8f.6.2026.12.22.11.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:12 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:09 +0000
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
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayrJMW5Q2X0xQRRf@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.2804947506470647308.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.2804947506470647308.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>I think you want to make this a list to avoid thehtmldocs indentation errors:

Yeah, I'll fix that for v4. Thanks!

>CONFIG_LIVEUPDATE does not depend on or select CONFIG_SYSFS (and let's
>keep it this way). So, let's gate this with CONFIG_SYSFS

Will do (and for kho_sysfs.o as well).

>Nit: please also include <linux/errno.h> for -ENOMEM instead of relying
>on transitive includes.

Sounds good.

>Let's call this directly from luo_late_startup() instead of relying on
>the implicit ordering of late_initcalls for these functions. We do not
>know which one is called first.

Makes sense, I'll do that for v4.

Thanks!

Chris
