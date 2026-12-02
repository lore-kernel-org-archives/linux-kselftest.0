Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183342;
	b=3bAsicjNJE8x36pDFuU8b6ngBgI5lzVoMVA5uyXt3/Q7LxNqj77GkD8D+kuoyXsbHJoO
	 uHCk36DEi/S5mT1dhTqhDBQEIzuxfis69q+7cjd7cZv2QktgMMogmScmjY3DR0BYzJk73
	 lSBUY0L2QDCpO34fQTfb34ZSRO+3ETyUVjBheapUjhHxY/o/Z/oZQ81+iLzgfud6NGJ63
	 xSi2WNaUionBd5Ur3pRg9Q28hQd1WTbA95bXvJ+Rs0gFjGL5XH70nJvJ6kPOvplZry6vp
	 0O2kQfnkABVfzfZeh9WeN0hN9zGTP8DJffXYNrp2fd6LFeG9Rn+uXzUSFqytQ2TB4JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:User-Agent:X-Original-From:In-Reply-To:Mime-Version:References:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
	b=kRiQFep6WEJQ0uMEpWqYb6Pz2Eo+voJNp2taWnmpH6ItFSz9YbR0ZtEzbI5J+WKjZtyz
	 5JMoNNPcbTkITYcEcL82p4vF4Bu34JvWF+Zsy++/9Ti86JLI26Y19SKbQBmIYLad7QYJM
	 DPAsC9H3/MVsE/jhDvi7BrKjOq08lIKVIGUza5kIG4PCIGcmBZ5VLFAqA1ny0zPbR07DP
	 ka26RebDoTBQyGtjUTjCMcZFlV7oWjMGey2zbbSbnwMDFvVRW7t1eO2uDh9+M71A/lQIZ
	 Rv3oZ4vKEhVVnjQQTX5JAP0GF32RBJ8LtrRypTx+hRgFKQmGRWPuu+CQV2OFcJYpDxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D+25LlHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71279606A325
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 03:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71279606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D+25LlHQ
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4e2fcc300so113246727b3.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 19:49:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183341; cv=none;
        d=google.com; s=arc-20260327;
        b=RP9T8+MOZQD0IoWxl+KHO6qIM6n2JjtD68vUYsRUcljX4ZBLFx285xLTHS5fb2Huuz
         x/NV1lQcjd5dC+dE8o9EV+lDSBcLUU5zp393BPz5YeKMMwGfepcJ9Bgj11E0FrhB5pY8
         QgMyx0lnB+XjPJgeInaO5x0vcxWMe5Went0XxuFAvsRs0lWzaR5/IAasFHgF/jicgN1F
         Wv3YzV36fgM/fbPOvf2RL+ws9xtDJlQo2n1e37pt5aJYFs4r0w2Tqn1HoGl0Wb0rI1d8
         O0dczR9aIjJfe6u4fVjZkd1RZpurlyBy2FN3zYslxzbr5Vbd/Yas04xcJFz79BJS4Szs
         Z8zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:mime-version:in-reply-to
         :user-agent:from:dkim-signature;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        fh=zeuJDSo9paXanZkBfU5J5QaN0RogBVf0vwA5H6QfXH8=;
        b=FKoBPEcfrz6Fn7HhBcgkvpMyk2NcRLwKc08g3FNd/PBw7OVvA3S1AHCo3zYpkbQ+bg
         VzoLA4LOmKa6Wv+vpHhQvs3Bv/NigEtaO0ekTP3MKtOuPSBekGd70XGsE7e8f21Al1U2
         pidPvgXyJdgH6cSXY3gg7g1M/XmmEnemp8IBAiY7+7jdi3r/H3GgbmPruBWUS5bvrVO7
         2lhq0VkSWb3jW1XIPRvGVyK3c2P033SrdAGvxrv0w5z5iiLhN8nF4M154xVEE7V7wGSy
         inCXlJjO/9CkgHpC3c4iiU/mT1/g8oZKsI9X22dkWOjZS08uOQp2WfOa7vs1xUojlrOV
         8Vdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796183341; x=1796788141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=D+25LlHQSl+a/8F/1Yz9m5v+Ek9rWbhs/juc+urKiwmkYlTdS3MBRva12CdnXvXXtV
         KWYBw2LgAfEDJpiQL1ctQRU3ln4QIz2RFck1cbYPkqExyaUyRbn2z3yFXWhxcgpqXsih
         rUVQ4dIrYI6DHRpO3UiF4I55oRlTQdaE3eQCBAr9BfI/HjyQqLighJtMBgx6vNHcufrH
         OqE8WBnURRaH++RLLiwe/ZMcQPlt+VLyr3FZq8naDMJsgv8B6nDSipFX66vLFqDw+Hez
         2r483gyx01aJNI+ZRSEHqLkK9gC8G9syh8la678Zzos/rGMHFm5HTqYK4ZdHfYgozYw+
         gKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183341; x=1796788141;
        h=content-type:cc:to:subject:message-id:date:references:mime-version
         :in-reply-to:user-agent:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Yv7vuCNVjJfwZvjd8TCCfAI+iwXnGHf5gRJgCY0U6oc=;
        b=s4D1a1G/GUUNfRiEUtY1GhUv5iFU6qUuITvuS7hEWnSUQeR017a2HpGSeGQO6O17a1
         WZ9csw9avx6W/Q3m5i/fceDeF4CytQkMuWZUrqtKawAt+PwykIk0H1dvq01k/ZtguR+q
         6nSxFyADYkzcnh5/wS5btoC9H4hdd3pIL3FHrLjRCCbSQGKH6/elziF2vwwuAxUSk82S
         lINkQx9/0dhu0mpEH9A4ptNmpFIDCj7CBU/iTZ4WiNXXjta+ruAhJJxM7g21uUrKtbNC
         oZJLYfFfSpo5rHOgaJBqLuAUPYvm1tl/YjBWeZM0ekKVqtaogHGjcjPg+X7TghCzGblv
         wCiQ==
X-Forwarded-Encrypted: i=1; AL+hErH57BRfeCK6VwMN6cDtyDWQRwLWHkvkpReL97wrS/VJzk+NQaYzjx2dW6AAiooQ3IT/wtBt2uabiPPjOyauXug=@vger.kernel.org
X-Gm-Message-State: APuU4Z95Kt1Dp69Taa3/esbsSPo7vCDFo2cN9XIVASGjDewIJ8Y/tm2p
	B1wWYzZBCoycRl8+pwcjqaxdfPwO0jBGs8UPXl4zwRHuJJg+eOTr25Sr26RyOJUuaxlkzJzshBM
	CbAUBh5YWg29b2UpiQIBu9FU9BlXdE+CSUO0bL88hQA==
X-Gm-Gg: AZFdTZeCNqCWw7FSlkrjXSnc6mUXhO2kEIG1uwHS7OYOu85QUuKESrRzl8xW9KXHEVF
	CTJQDOD+2sSApgGT5H0cSymma66y3OEJq2vPF+gGvX7Uw5UdCzjnZnqSFEwhdiIPGAPOtEuA6TV
	1V5jzcVa8uwXkggAzFo7/DzSbYWQsIxQE/3Tik9ycCqL1o8nEVn0E1AwKrPjI5/rvTt7Of1vXDO
	d/noC7PKwyQ6n/QVj9lKThLQuXaMh+L5xgSooMfeR4gKRIoXNIGQ0SN3CFz1wvFn0ajeC6tQDWm
	a1t0MDAg2VvgD7ArcIZ/2Uoo+afNiL4fMol6C5RuQAm4w+B08fkKljVT88x44NLkPhlHiLtXLoY
	HOYMubgT7/l2TZmqDlo2Etn8lL0zr/V3h2To=
X-Received: by 2002:a05:690c:9a8f:b0:8b5:942b:135d with SMTP id
 00721157ae682-8b5942b15cemr76722667b3.58.1796183341268; Tue, 01 Dec 2026
 19:49:01 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:49:00 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
Date: Tue, 1 Dec 2026 21:48:59 -0600
X-Gm-Features: Aa3M54o_WTgpanL-dLuISYpJN9bpyu8qbiQw_ZanTdHMLyGH7DTKrMHf2mkfilc
Message-ID: <CACnXVneq7iv-apbzhTsUotqqOFq9R7Paj4KCYpabJ2fUfvpJMA@mail.gmail.com>
Subject: Re: [PATCH v13 00/11] riscv: add SBI Supervisor Software Events support
To: pjw@kernel.org, himanshu.chauhan@oss.qualcomm.com, 
	Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com, 
	adrian.hunter@intel.com, james.clark@linaro.org, will@kernel.org, 
	tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, conor@kernel.org, anup.patel@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Hi all,

I went through the Sashiko reports for v13. Most appear to be false
positives after checking the relevant code paths. I've addressed the
following findings in v14:

- v13 02/11: Keep a valid task pointer available during nested SSE
   entry [1].
- v13 07/11: Validate the starting kernel frame, fix function graph
   unwinding, and share the user address-space checks between FP
   callchains and DWARF stack copies [2].

Thanks,
Zhanpeng

[1]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=2
[2]
https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=7
