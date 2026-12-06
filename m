Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526433;
	b=KSMP88j0DEGYKfdtRvBr7JFcglNy73UmznH5pgOa6aTiC88lHYZ23rU2QGgjOEQ968bB
	 yiSLXbI8kwWuAJuZc+L2h2B3/mWiZAajhx+7HB5eyu8UQNudjF1BQb7hBDMNgxGn3Vh8f
	 2lSDrN5Ma81j8LfNkcdvPGf1jzxfliZdpgS0eFQ3R+uwf8AmId+53KPgoTDiDGVWo8s/7
	 SMJ//eVPkEXFRDh00uG4XBNhEGKwZHHQeKQ+ntHo2uJSI6sSj90cnGZBVw7Og3aK20VEJ
	 opLyun1U19rOly0POcP03nVqdX8e+RkMWMwl+iKeJRi00h8r3VW52F4rs48PVyQUyJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0YzxPs19jnex2v1vpWMtnyn2Cycr8F5m+6Mq1uQ84IU=;
	b=byBzRjapQZBsj32yQC3Q/WCyDFrdW7yXl5U9cf2TQzx5YnCkTmmEl/gwiPrp1HRayQ+E
	 Ksp3jZrpKo1rVml9hV82w+0aszJSAzoqR5B2O3ADY3fuKOR5bmcL6hu7L3+r8/cKs7ujT
	 0hhvmD4G29Ur8PycipfGmHQC4bXnhi15USupwk1BlkxScDw+9EUtXCFy1oHJmizxs5ZhU
	 k4+4PhcFzny5k676x9hHJyP7IW2x30SJv5zUOqTwFfzgr8ngjUU+SLzAO1rkXmFeDJ+pK
	 tujqTnQqBmr3Se3N7XjLlCD/+Yb3kwjLsmAgGDV+ivSYvWwK7J7haKJnxr81Jj3j2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kcjWbPr0;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF10606A31F
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 03:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kcjWbPr0
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-920fb8b9859so70366066d6.2
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 19:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796526432; x=1797131232; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0YzxPs19jnex2v1vpWMtnyn2Cycr8F5m+6Mq1uQ84IU=;
        b=kcjWbPr02BSPNvICM6SMybGovbqztSw0uOxyBjWJFc/y1O+Y5fIzlhv5dvw0Fg/rA4
         JeU1clkgjhJlu9jiuz0FLGBDPcsT3p8R2Lk0qjt+ycT0gUHhqyV1GstBueR9nPbxAde+
         hwjSrAM6Ujb4y4qDPDehZRrskiKVVZzi0Fb4Q06CRAj0sHVOfEF9Z/AUupXKRLA3DwfT
         xylGfrGS7WEY5VELYVoWJ8KDUSZGWaGAWIWKHUb99wdoEEHdZPQwGUYLrwt99ZSfPRWY
         tn4qx00q+Zs4xV/67NvNAE7CwhlmD4oosNuQRuetdWJOiECJbzfUPWKymI4xHwQnR1/4
         zcNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526432; x=1797131232;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0YzxPs19jnex2v1vpWMtnyn2Cycr8F5m+6Mq1uQ84IU=;
        b=l8fSo9lkOcF+XjoUtQlxgvv0tK+iuF0sJneZpGxvDUmHmUUMrI2O9zoccrZ2lTHkXT
         udYoTWcIHjF+v01ZKq9eFPKgZpFSk56RICNjkqFetXC0e41VMNExS6mzQLEs+M6Si6sa
         vQlpgRuPdbl3uT0zKq7kwwAC6Er0SsXiHFjsbXtgZ4zOaUsUZkTPRcAfuuEgU3biKVes
         Np6PLxwuJkM033eHTtUReS+fGpgNuxHAsLBNQ9TpAjNoLoV4Qhmgz/BfPeg/ePJJfwrm
         y06eGnYV00OHIa2+YlwjPZq/SY04EhiXYFml3KWQMw1tuLM7yBjsSOXzEtAiYWOgl7s4
         hzsQ==
X-Forwarded-Encrypted: i=1; AL+hErHgUb5JXdgAl5MTwnOIElgkgyYinXkSDWJr3/YEUn38inxxjSxteEOgthw5/tPAM/WnT+WBgKI+YYRjFK4l7kE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYM0W3uGQ+naudGC1D/hM/i9K+0p0gVTJcA50cJ0zdCUt23kiS
	FOcihu2Ri39Dz93caYyWpxWzphJXUJSinUX2EihNx/rnOcdUJEdrvx+KAU3nOBkwaMiSQfjdKNq
	PLAcwhqcwUQ==
X-Received: from qvbel5.prod.google.com ([2002:ad4:59c5:0:b0:921:101d:2262])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:519d:b0:921:d76f:1fe7
 with SMTP id 6a1803df08f44-921e245ced3mr100827426d6.26.1796526431688; Sat, 05
 Dec 2026 19:07:11 -0800 (PST)
Date: Sat, 05 Dec 2026 22:07:10 -0500
In-Reply-To: <ACT-WEXM.v5.r0.20261127063407@mojatatu.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <ACT-WEXM.v5.r0.20261127063407@mojatatu.com>
Message-ID: <willemb.39717ede7cc4d@google.com>
Subject: Re: [PATCH net v5 0/2] net/sched: act_gate: bound the cycle time and
 start time arithmetic
From: willemb@google.com
To: Jamal Hadi Salim <jhs@mojatatu.com>, netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Victor Nogueira <victor@mojatatu.com>, stable@vger.kernel.org, 
	syzbot+0054fed3dc9085390f51@syzkaller.appspotmail.com, 
	shaos <shawnq1@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Jamal Hadi Salim wrote:
> The cycle time and the base time are read from u64 attributes into a
> signed ktime_t, and the cycle arithmetic built on them wraps when either
> value is above S64_MAX.  With base_time = 1 and cycle_time = all ones the
> timer is armed in the past on every expiry, so the softirq never finishes
> and the installing task soft-locks the CPU.

> Neither attribute has been bounded since the action was introduced, so one
> request is enough to stall a CPU on any kernel that has it.

> Patch 1 bounds both attributes at KTIME_MAX and computes the next
> boundary with ktime_add_safe(), so an unrepresentable expiry saturates in
> the far future.  Patch 2 covers the accepted upper bound and both refusals
> in tc-testing.

> The 10 us schedule-entry floor from the previous posting is a policy
> change and moves to net-next; it follows once this series lands, and is  
> not
> part of this series.

> Changes since v4:
> - Split: only the regression fix and its tests are here; the entry
>    interval floor and its test cases move to net-next.

Applied the fix to net. Please include the test in the net-next series.

> - Conditions states the user-namespace route through a filter, which is
>    the minimum privilege that reaches the code (reported on the list).
> - The test cases match the kernel's own message on a libmnl build as
>    well as the strerror text, use deterministic signed values instead of a
>    2^63 decimal whose conversion is architecture dependent, and assert
>    the stored value instead of only the index.

> Jamal Hadi Salim (2):
>    net/sched: act_gate: bound the cycle time and start time arithmetic
>    selftests: tc-testing: act_gate: cover the cycle time and base time
>      bounds

>   net/sched/act_gate.c                          |  34 +++---
>   .../tc-testing/tc-tests/actions/gate.json     | 108 ++++++++++++++++++
>   2 files changed, 127 insertions(+), 15 deletions(-)

> --
> 2.34.1



