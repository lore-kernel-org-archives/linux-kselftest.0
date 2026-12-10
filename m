Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893165;
	b=rRbc+tJq27tDo5Dw+UrPAJSqoSKnU4q8iI9G9e7aKTy2seWenpPxBePRycoTTtML6Dml
	 ijVqFAjkynKPYuAYuoOrhaXk1wIrOJWO08h5QIC0WHyjujNdIcGzs9x3g2kYfkYcNchv9
	 F3JMomUSmovlYl7rzQMkScAG0y/RrJPlWmZLgwr+bqvZZ8NMFcT98tTtqhEfeiYZvY38t
	 Hw6uWoLkjlYGM8poSCC1AdcP5etVzqz1BN7Y9/Nzx6YiKl5ON0ugTlO/kEiIuXNIfwhlN
	 pZxCxmRRsblMltL3xroHYvcxIKO3ntTHR1g0reqOAXTBRdjLgoqFtQgrdNCOjS4cHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4PfSfV5Hpw5eLSrJxaPsq3g2TwMKJWdiu60AMuv90nA=;
	b=Mg82aGJBz8JFA4yFUdq9ldFvxYWWfqf14GOVhSl9+VjL2cu5Twpv1ymUxWB7tPKb9CxT
	 QLOS8Q3myQ/ouaXU3rciqhQJTApxc6LuTHqdkAL+UCABrNdmU8sMdNdosH/JaR0uz/H/Z
	 oWeWR3x6A8gO5iaLlAOrjCZHty1CwzEYYige8Zcp4DMe5ZiQAtTs/uTpwG8np++J0vBOu
	 OLjHk2QAGZvX/he1Pt6d+NRHDHdISfBf3xxAO6Mayflhy1czqoXlj3z8VHYeh/ujW1UU5
	 0bUFZ74oNuRgWYm/M4D3R/zM7errinDD97mFVlLFAZVOrjkZ7VneRINYE8fE1676qAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="Bg/9wN01";
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF7E606A33A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF7E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Bg/9wN01
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso1052036e0c.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893164; x=1797497964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PfSfV5Hpw5eLSrJxaPsq3g2TwMKJWdiu60AMuv90nA=;
        b=Bg/9wN01Lp9ceAc1dldngw7f7OidrHLK0qu/2dwQU/wssWoJeeWwx8jkbMZVBm1cDP
         pJwpK2MUv7Fsie63EkimOzp4YW/S0f3jDyuGNR00Tz5hzCt0TESb+QfRWVaAjfss7R3e
         QqkKT04xBZiEvZXZHTTa5ELDQBX6NA0PR/lno=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893164; x=1797497964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PfSfV5Hpw5eLSrJxaPsq3g2TwMKJWdiu60AMuv90nA=;
        b=Cm+iCXWHtfD0DLlzJkSwWPWBSKrviWtBAyPacLKA8a/jZrpZCnoU/nHpRCMyImAQSg
         vZDtVJ2yVSuWZ6gw96tPyr88iFsoTCNdeI8Gow9eYneJItYQck5+ujxFYQtvYPrZWAT2
         60VL34IV8+AUlYiYDo5V19zP7m9R7hL7xlfjEDcoBr4h7ttyDkc2nAFGKaypV+4aCMc8
         7G6+i87Ehm2Gcp5r4G9SNxdm2lBTK9hkidIfOC1y+aXb79oQ+SyEkdvi/ToXdfTaq4To
         2vhuc5NZqO8y8NjYqlyqIXHRWPX0h6QbpHArssVaxoxNc+jduDWiC1I/0vTcn9SHC/WT
         N1+g==
X-Forwarded-Encrypted: i=1; AL+hErGmKr+EPF5qFxtK5QgIZaR3o0lqTFGrxjdOuRWoYjQw28HkTHtw0mK/hBCncIS1oHFSqpEP+cmb/vwh3e59pWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiVzYiKzy8a7V8gpxzRj73iDn3rQy1zxJp4PPwczQT3YC5nihT
	Vgf4RJqWgrfOptyogvk89swneyL5JuGMV2xKEynAEa/LUXXgcuywtT8/Got+hU5LoA==
X-Gm-Gg: AZFdTZchBsETszcuFxnYvb8HoO0Rs2VDlihGkLftvU6PBgjK89nNsNS6FLBOU2dbIQY
	QpX35o2xfZjdc99f5MbEJjpaOmCk/lQZgehWo42OipAGMQaSXt8DMNPWpxNmmUHYvVDkgyC7vCZ
	jZkoUMoT1p1BsimL0uUMb0UkGjPY30Nr5faXhfJ9KFwPOg9MCpHoOhsGqkpyRdI+V2E9+dqEu0I
	W9qROrwvaBqAXjopLqR8Iu1HK6RCniOUtbgd7UdIpapxXPee9OHDUCdZxp0fwJaE3PVIxjkJS1U
	AvQY7bOGRKbA3p7zEIwyuWe5IlLEk1j40i0LECKX3bA3rft8C0H7mi2cU4JDw8F3nSfR8F/U37k
	OveYRhwf/gEWEdmn0lCeotVXkq58bm8nQ95+huGtwKmE9eFMPUEA7diMzYSlOwqnoD7wVBjv2th
	HevZMDr2hj1dQTTwyOhbKy0bt2GEGijWFE3r16WN7Jw39NlllgoYtvSmvP+Sa9ek5nDmSLRcOCi
	RSR6ooIHUsaRnyX8GLtZvgjXlq7ErJP2WvSISpbTvH9iAZRe6zep/HrRgU3ih65CrozuCGgy7dj
	DDnBxBvnVQOXZep40mmC28Ftk3C7o3T4lZN2YdluEeZyaNvYaqV0yhd+oLikVQ0jiQrDd63jtoQ
	k5qUl5oGX8mqoFDHQqo6KCJExG+NodSkUMDccvDVJNGbi/EfoVULUm77UXJ12ecjCajlxFWN6UB
	UOhOMMAWXzDuWHUKmWNaBPpnWSMfHKyzwJAehTUGK9sYEhvKp7ljW1bG0hJbuO65U=
X-Received: by 2002:a05:6122:3d0d:b0:5f0:18c7:6dff with SMTP id 71dfb90a1353d-5f0532d4696mr3035594e0c.13.1796893164463;
        Thu, 10 Dec 2026 00:59:24 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:23 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com,
	ycheng@google.com,
	ncardwell@google.com,
	mohitbhasi1998@gmail.com,
	tahiliani@nitk.edu.in,
	lesliemonis@gmail.com,
	vsaicharan1998@gmail.com,
	sdp.sachin@gmail.com,
	gautamramk@gmail.com,
	david.ward@ll.mit.edu,
	vinicius.gomes@intel.com,
	vladimir.oltean@nxp.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 0/8 repost1] net/sched: do not commit a change that fails
Date: Thu, 10 Dec 2026 03:58:35 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A control-plane request that returns an error must not change live state.
Each patch closes one verified instance of that rule. They are posted
together so they can be read against the same invariant, not because they
share a file.

 1/8 net/sched: validate the size table before a qdisc change
 2/8 net/sched: unbind class filters only after a successful delete
 3/8 net/sched: cls_fw: publish the head only after the filter is added
 4/8 net/sched: sch_fq: validate a change before committing it
 5/8 net/sched: sch_fq_pie: validate a change before committing it
 6/8 net/sched: sch_gred: validate a change before committing it
 7/8 net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
 8/8 selftests: tc-testing: cover failed changes that must not commit

Every patch carries a reproducer that fails on the unpatched tree and
passes with the patch applied. The fq, fq-pie, htb and fw change paths
also have tc-testing cases (8/8) that fail on the unpatched kernel and
pass with the fixes. The gred, taprio and size-table requests need a raw
netlink message: iproute2 rejects the gred vq count, a malformed size
table cannot be built from tc, and older iproute2 does not expose the
frame-pre-emption max-sdu; their witnesses are the series' reproducers.

Two instances are known and not closed here. A change that carries both a
size table and options still reports success when the estimator update
fails after the change was committed, and a full-offload taprio change
programs the device before the last two checks, so a rejection there
leaves the device running the new schedule. Both are tracked separately.

These are pre-existing error paths that never preserved state, so the
series targets net-next: the behaviour has been wrong since the code was
first added, and a backport would change control-plane semantics on stable
kernels without a reported live failure.

Reported by shaos <shawnq1@163.com> with reproducers, which were verified
in our test environment.

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

 net/sched/cls_fw.c                            |  24 +--
 net/sched/sch_api.c                           |  29 +++-
 net/sched/sch_fq.c                            | 138 +++++++++---------
 net/sched/sch_fq_pie.c                        |  18 ++-
 net/sched/sch_gred.c                          |   5 +-
 net/sched/sch_taprio.c                        |  49 ++++---
 .../tc-testing/tc-tests/filters/fw.json       |  23 +++
 .../tc-testing/tc-tests/qdiscs/fq.json        |  15 ++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    |  15 ++
 .../tc-testing/tc-tests/qdiscs/htb.json       |  18 +++
 10 files changed, 216 insertions(+), 118 deletions(-)

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.43.0
