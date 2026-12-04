Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392293;
	b=CXyy9C9FxXxIRqDGrT+/HoAtU/a9zgiD8kKq6UPtOGKTpLOmnXYczY07nKLmOY0p9phm
	 ZqKwM+/VXajN1AlxXJYjZbJO6Jmx/A7ofIVzhSqWWAUoDrk0RqdA/9slHwgejIQxEguq/
	 BA5CIOqbLI95V81I2z19mBuE0jq4hZPtU9C0Hq7wI6TPgedbfQ1xhCk5F1nmLZUnFkvak
	 wo/0djV+F6CCtf2RhUL9kB69UQjG1ooQxNrguO/JvD69wVTopsd/alRtGGTnCdx1IU2Mi
	 YRy3jgOxkJSiesCjiJeHmc8Cf/HQBhz4ywji+bJhQr1md9bIRqcy1hWk0DUeQKMm6HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
	b=S8YxvliDSNxeY+VI/6KVCTvxzOoLLON2VIShAbfNo5kccERkVceUhVoKTAU+Dn1Hzd38
	 iu4eAYAKu/GbK9Ysik/EvGwFXzo0Qc3RM7FkqBn/INONi2rNorLFs1bCRR7hbU+Ik4Sfy
	 /uUVE9M6/ytX4vvE8q4ASrtOWXp+8pzkPtS/3ZvM0wEZYfz1o7SdVkd3lArn9lsJ5N2+9
	 CYRVdeUby/xPxJNJGh8lwJz0G7QGalSzNeCW4/Rgxej0Wl5/g1DQ9RSlNqbkCqxiJm+sp
	 g16ybxpUmtIuV0XGwUPJi/phtRe9LSMOmeLNhfvEJIKIHha7ZTEUS1L6ZXzBQ2vMTPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Whkvil6h;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D799B606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 13:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D799B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Whkvil6h
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so2011788eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 05:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392292; x=1796997092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
        b=Whkvil6h3a0RZ2ps5TiUklexhKRTfJmtrtU6BGbz4DujVg3LdgLSB3l/tRCTr0Vu1H
         soZ9v+DzgN4LQv9ZLrwCge/0pAUfP2BYiKidaoP0mdgEt2WyPrlMXRx6irofe3wKP+FG
         +ZEuHWnY0Rl2HJpM4Cu8/oofzag77E0ZiISKFlWFj0/Px93ae3r3c1EQQ1fjZbbFgP1N
         5gd4x1jTcDhUg0+zARinafCmDyyjGMNgHbzZwEKCfZitZFVh6Qhg6eZEL7DiRIDkm24i
         7IJAqv4aCbK536NTe/P8pP9gho7/x9OWZsE+5OvaKo5j0xlsVw/8wPQe/NxAWBB7flTQ
         E+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392292; x=1796997092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
        b=GbnZTz7etmG+HO14MP6X039YhK3sMZZBIJxLrwgt1hzFdPzdQugf+SniNGmj8htJhR
         SJ6FUBL9Eja7gjOrQLCd1BV7TA9g978ZUYR5JGK/6CI+qWh3de0VE9TP2BMzqFjf67Jb
         hv02CoYEdxUvP6/TroLGQxTbIyjRkRtaxVsa0YnGkvTxDmt7x3boS49uqxZg/YSFV/kY
         Fj0k4nLm0Tu51j5VSH4IV2WG0SGjgznOc24HLnZhAVdnN7VCFLIVyvuoXwRjvQx/FrRi
         Cp3SPJcFjvFFBvm6rVXuoOgCqPEBDGXLE0qJH93eO/m/u6HxgUZ1/n2jd467s/sfdaUl
         1JZA==
X-Forwarded-Encrypted: i=1; AL+hErHeD01jiFujCy8JHMyJ4HhzyQo2hGbmrVv4EjFQW/nYIAvIksxkQs3oQ3ISlyvIW4Vz0BQy1d023Oxc0pmk3cM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHQzOtRsnBAOmoWMDla3NhwNuUqmbX7oWmi89/DcOGwJkuDpix
	kUiIYPddtoS5CISeCAHbzf0QEGUwYIO0hzWedbNZCFHu9xcJE8RTtEXG
X-Gm-Gg: AZFdTZelt+1qxZU5GzlFOey1qMQMDltzPDztjzfoNybhOoCF9HhG+WzcvxF8/vySxsy
	5oyI/iuF/RfdLnkDcGSqXNYQZSrgFsyb2n3z4Ee0hsBzeybxOpbHlORLohFoUXoy1nVa+5fkufK
	Co2f+mIL8J+Iudi3XfCXM5qREH8Yp0cKi3ZtMFj+PmI0CdEusiUlRk9M8niDXt6WUN8ROvg34Hq
	7tbMZuf05TAvZ6P0oAfy7vuhIbSED7Hhi7Swap0hlRKIi4V7q0AJISI8YpKkyGwcICVlDv66UuP
	y/RPl5mQ56hWW60CLcriCp498cAhOy4mDha/Ctz/796rs6AbGE/6SAIXnyfVcRKOAN+pzHbL3h7
	Sy27qLqAJnIVb1kRYX1lNZIU/7gBYme2/SDP61uhSxubxI+lABEA5rPvkBOz8exlnHJoYg/WRpK
	JmO/OUyEfpN91CMtZmlHhz7lJ7i+nU0YjQGB9CodbuGhziMF5f2YUdvUD6bdFg6EFxBDaxt6HG1
	cMpE7c848Zn2JwSk2JHfalux7C5Bx+4mYAC2x8aALRii+8ZAB4AtlgKmGxaB+UCefN6x8LtI9I8
	xTrjVwLTqJEyPprtTddpazvbme2g17HmaJF499on9slX1c2Zn98U2Xh7sgYbZfmedE3HBMlBb2S
	954o04lXEF2o=
X-Received: by 2002:a05:7301:d805:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-3875216c2a3mr2037108eec.28.1796392291852;
        Fri, 04 Dec 2026 05:51:31 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm8972759eec.25.2026.12.04.05.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:51:31 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Matthew Ruffell <matthew.ruffell@canonical.com>,
	Caron Wills <caron.wills@pulsar.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH cgroup/for-7.4-fixes 0/2] cgroup/cpuset: Don't migrate the parent's memory on CLONE_INTO_CGROUP
Date: Fri,  4 Dec 2026 13:51:24 +0000
Message-ID: <20261204135126.598380-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since v7.3, a child created with CLONE_INTO_CGROUP in a cpuset with
other mems has its mm migrated at fork. This moves the parent's memory:
the pages the two share, and with CLONE_VM, as posix_spawn() uses, also
the policies of the parent's mappings. Patch 1 stops the migration at
fork and leaves a shared mm alone. Patch 2 adds tests.

Caron Wills's "cgroup/cpuset: Don't make a forking task wait for memory
migration" [1], posted by Matthew Ruffell, removes the wait for this
migration, and Tejun asked for it to be split. With patch 1 there is
nothing to wait for at fork, so only its change for cpuset_attach() is
still needed. That part applies on top of patch 1; the cpuset_fork()
part conflicts.

Tested on cgroup/for-7.4-fixes in a KVM guest with two NUMA nodes: the
new tests fail without patch 1, also with only [1] applied, and pass
with patch 1. test_core, test_cpuset_prs.sh and the other test_cpuset
tests pass.

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

[1] https://lore.kernel.org/all/20261103075940.110308-7-matthew.ruffell@canonical.com/

Hang Zhengyang (2):
  cgroup/cpuset: Don't migrate the parent's memory on CLONE_INTO_CGROUP
  selftests/cgroup: Test CLONE_INTO_CGROUP into a cpuset with other mems

 kernel/cgroup/cpuset.c                       |  23 ++-
 tools/testing/selftests/cgroup/test_cpuset.c | 201 +++++++++++++++++++
 2 files changed, 220 insertions(+), 4 deletions(-)


base-commit: f7d2a428108d90a4e3fdd2c4d7e4660e780855ff
-- 
2.53.0

