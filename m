Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966142;
	b=m6V5MU7at2AY9gQYhYz4Dfkel7D7LD9cNLkBcKC5sDC3QpPN+xys8ovwhv9dWXAWUoid
	 KJBwVEw/4/Cs+wgVqVpuFj1GCbVA79zTlHFlWWNnGmxvZ69PWSEeMhTpFNTKkQIOgydQV
	 FRw6n0tDOzMQXDam9S94YKbjyKcUjJGOt1Fw2KZnPY5qzpA4I4dU6eobMdRBHTH/U6EQ0
	 SyDXydmHRSM/UsDvmPsyTHvuBLKC0W+uVK69jRx8MTVgLI53WUbatm/gE+kyekhGh/xUH
	 QE58lwu7QOiel12slzVYHiYMerv9Zs9hxd633ipIt4I9P66goKziOAnV2KdYhPmQp7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
	b=ptNq3thE2fmI+1ymer+R2QD2cN2ql0os8gs46k6BZBo8S9kN48LlWDWuvDKwAqx2ahM1
	 TRVTTVvI0/5i0pdHCQch+X+FoL1h7E/eVJ0kLyWnILzOdzT0tMIFpEGbiI3NSKWsN7zJD
	 P+PRpBuhl+LRhK2jrrujNLAk2u8bE6cjfYMx/rLMcgs32YNcBWEzDx9+R7S0la0d8S3Mw
	 Nw4tyLlDdcD168b6eeema96fgzSQYdffbfpfRa6C5UqH+JPN1LS09YsbE1Fsc1xgqAhtu
	 BZi7SC2vQC7IfKgBPxMEK7TvZW50rcv1L+uzxquJEO1slCXlz07oNpQ0v6GcX64NKXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IVJY9Flo;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E4B606A687
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E4B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IVJY9Flo
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so8669435e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 11:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966140; x=1798570940; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=IVJY9FlopDQcQIN4uesFkqDsHRSCPXXXZMGrx19T5ifsRMqMoyF5oyJKeT5MUG62SP
         8suIqpkh9k6xPE6Khy8OMaUq6uGTfFGnU04z1nUFQ0iZ9MyEy7CBgmPZryM9/Ernhto2
         8SukInaw1bsBJyGeI1J2q7x82RZ12TywqPyTA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966140; x=1798570940;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=c+npP0g731rdAFwrL8xS4tcX3gshzrx622jYq/or9YLJOcaCreDMX+rNTYYNDYN1Ph
         NSpHT4gVeHV2uRIO+qMs5j/Yhcw8sOkQJnVhTP5Izro1JLyfq1uO1jspF00Ye791R9Vc
         B14VY2RLVYw/8EpjqRpuLR7ZHwtm3Fl+gID41JqqTkRls8x1WPg1njBty1OF8CUej29h
         mo9vQUMmlCG9qy14Ue0kFgORHTXtvYue/tEp9IhS7EFKNMxvGVxfqMylgGA4jlqgvrky
         XocFnjWn2DO1m6Q8qiKOhDOntFLzPUvlCnQSk5phbNDExMm1F7MpWCCXt4/R1asTbWBH
         3eDA==
X-Forwarded-Encrypted: i=1; AL+hErGE1AnkZtCD2WBbzaYNh0kQGvdh99iiYyq5Ezuesa85ZxvYtUcevz3MySPIC58BK9vGMIsYZVR1vXhs5Grbgr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTTD9Muo1e7s+Db4TXLkJLA7zAdcZKRYD7hFRqE6CbG5uo0NR3
	4vZP3OXdOcmoHR3y6SyxZkgXJecxMlEDmyWciR+t6ok46GJwthXOwt+rlU7vKn196h4=
X-Gm-Gg: AZFdTZf37CnZQNFe3u2D9PPjUORzpWXgeYMrASkWdRDu3hh566g6Wse4EK4d3wdBZGj
	uYZIcYHY8yV9Qdbpx/Nd1fAZm6DheVMzHhxXQVnKU2GszOLHQ/sKKtIyzHabDh12Sf1Lu+WBlSu
	z8bnRPAKcF46I74oEojBgymGKudsS/MS+IZw6ReOgB4i2NfurJmVbhoCbbaOmPjcOrSvPr2QyXw
	KLk+ng90maLFxGB5ZknyFuL2uzAkw9Tks3mpUJxR+T/EqwqCT42cMVbbvYKjCc9C297all3NsuC
	tKSgNnO/Lj90bYRQckp0DJHHbaSqmZjXU/6f9xf5YP0y6IQDrZptUliBqVds0JqhRgkMNRHRxh6
	d5jKUihCakTexyQyLvF+Q9f7yMmYgGsXkOk+D/138QlheXRjf5ACB+PJWyHYf842EmNvE2YxePi
	4nPre3PoUQAivRbzB3qWLBIk7vFYRn5cat58XiXmbuyGVE6vL+6guKLugA1G6qVhSHSsMCXT4jc
	9FJugyBfbr09iKuug/tTCPeWdOlPKZr+AKfnn/d2pTcIFGQPg2d1grTk/J1q5bCpEFz9BPfIGqM
	3BjCMV2/82CsXyN6he6fVFb5zGdAeu034K5byja26gK28018Zh2lRAF+vpg2d12BKpqP18fMUQU
	nue5E302S1BBEFgRyCGO0xEt3GzD/XHqw0XNTQor/m4n5m9GtnUzSrL/tok7L5IcQ8AQ02h1koE
	QCjqeCGQQDB2Jj+sfpdOaheMtgchPFEMVESnCxpdOA9KhCkpyEQNMy7/ywpMVtupYcGOeF6p2ne
	9a3gIsa8I9K
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58192185e9.13.1797966140419;
        Tue, 22 Dec 2026 11:02:20 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21550164f8f.38.2026.12.22.11.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:19 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:17 +0000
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
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <ayrJOT_-Dg1dhoeH@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.13591868302091065676.b4-review@b4>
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
In-Reply-To: <179788894484.2551658.13591868302091065676.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Sounds like we are spilling some implementation details, perhaps:

Thanks! That certainly reads better.

>We also have: early_init_dt_check_kho() and add_kho() that can fail and
>leave state as "none", we should add a helper to set failed states there
>as well.

Good catch, I missed those. I'll add a helper for them in v4.

>I would call from kho_init().

Sounds good, I guess then it will nevertheless have to go before the
kho_enable check, since kho/incoming/ should still report the handover when
this kernel has KHO disabled, but that should work fine.

Thanks!

Chris
