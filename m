Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615981;
	b=I0xme4IXZQt0V26eFZnusNN58fCnfV8zE17zs9uRjiiffRbNpRHmyCjsvXeLtnCkGvOl
	 1ECMWn+5qAnw6Y//u6ntn38y61BPeDaN+VCG7yOngascD6Fo8a3J9SsMwMEXmkjEcx7dV
	 /J6gaxGn+0JUweHVMtG2GcIkuefKwhRtoZ9jhTsOeVW6WjM71sTGH3e+xhS+P4rXrwnc6
	 BevJbN6JVF5nNP7aveYAYv+axoDiU1W3i9tdEDiceqZhZM5FSCJ5ZAADN5f4RShnDM0DC
	 eyG9eu4YFH+0VSjW8dOgk2IdoqMQ9MPqgiQ5Z3AaLc7cGyAsbfppCy/cyjSuC2InvNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ur6DrWAU8lloyTjCjo00xEvcjs0oT9OzPMM6Jzjj34o=;
	b=LmZr2lUM1ehOK5vvMayBEkzgTcguFLyD7eK9A5Qb4xkGhhp652rqj0nTba7c54dd23yf
	 vB77Gr4ULQRJ5IFQeVvYN+FEd3VVkD4zFFYlQQWqXKX6OzRx0NUooHivvvWau9kmrl4ni
	 zxxyfjRT6GmT0YNuV/AB0jydZNWLJZpSkBOm2hTyaZ3GCQ7PAVNyGfPP7byHLUupbfzU1
	 lx5Xkh8ZwI8qpp1JCUfwMV/5nATqkJejPwHRjPjOIM7zDyTDQ7kq4DD5b5IBVt6WztkVF
	 AfmYyHzUeQIALKNbAfkJCQO/Ssek2sMwR7nsURzCq8BsuxEY3dY6N3K35rvYYzjFM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTCrloUf;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2129606A335
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 07:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2129606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTCrloUf
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso4251124a12.0
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 23:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615980; x=1799220780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ur6DrWAU8lloyTjCjo00xEvcjs0oT9OzPMM6Jzjj34o=;
        b=hTCrloUfAdVI4mFeAj3fnUjmoa2ofcsKXHzhd05G2HWNZO3zXRN/zDr9UBjK+TnWan
         RiqW5GActuTMekY0GywUUXZ9E72t1CLVe1QVKf+EG2kdgQsnp8XJ9GgtDCkmDn/88C/M
         I8PBtuhdt+vhtR16QRamEhaq/SSG2J5IrJB6HwVSibALYwHeoTTVC+IV1IJ796tJDpgv
         R+uY7nmGp4UaIHZYdRx6ahm9xRTpXNo+iPKH70F6raTQhquLS9FzFHuPlUda/qLXgkwt
         gf4PTNfkanLEGISc61J3NyNgBoUdaUsPPWPJAmjDJKk4sy/+VAWkmaxl6DtFIG7I3c01
         APhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615980; x=1799220780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ur6DrWAU8lloyTjCjo00xEvcjs0oT9OzPMM6Jzjj34o=;
        b=C/1l+769RoeS46FzU11np5pDR17w/JIvsPD8y9qSR+hcdpSoQM/KxSeahclvtAufaM
         9H9z3gyR6j4Tyouf2UT5/eqPaynjVTheMkWUD92XjGidwdHgc+LvsqPC+lv8Lbw3WjPv
         H/dCDvxhOjG/8CrIvGHXKRK1q4tmHMMqXwidpNahdA4qLAEydbxWKVq1f/rqMNLey8W/
         EHxrcjcnliWa4QwLdBhqQ31MjYxEfM+YDxSBPQTqBnRuegF0VFiSIYATDo4afxb2To/U
         ezheeZvgXflT2oebVTYiFyoogN4C7COuAAToZxl/yuO4YVUZHOmnyvt6kbs/9/7usoOi
         FhwA==
X-Forwarded-Encrypted: i=1; AL+hErG1GerxDOBJHATOYkPjXyp29xUhueJ5/a1T0ldI30E7NohYFEeATVQTCYhHUbDsl8axf9IEBxEyKsvJxbmgQMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkLxkbeuAk9EN/OWwTQ9ZRtbX/CA/UgYX3sqYwWH0OrvqV/toX
	zN6poGs83ccYt5Mzb6Sy0SkWNJLjoVh33ce1lYURfsYbM4Dx5yi8vp9e
X-Gm-Gg: AZFdTZfRIURDk1176c0wkaHe47RMSt+9oGlJtnHm1HEDiUhz1EUBXaYQCo4E/MZW/uh
	ZXNW33T7on6VxYec2a54fgCCr50zX/AMjo2ER30i0kYTv9p1imthfgWE0Xuq/LGZzCM6cwGnRa8
	OsNNKkBGBR8m+kvHGb5OYGY+1kwva3WWD2yRPrwZbj/f0DQomhCjCx3vcNiHDT4e7WhlzaFvoWV
	RYzRYqwEl5x7Jn8MyLlkIWDJYiTPvfEbTdhJO7HJyj/R4YCgeMaZrgOKdMOecn8/9KiN9Il31FH
	2w2IkhUoNthoZS5IwLFkuNAS+gTdIJyZ9YTHb/O+Qbfw5jqG6rulcwXDTpSwpCHFLDSSwQQGiZQ
	MsKPsxY+DM+UHBRZsXjXoWU1X4JdFQRDnh7LwNEwpZePYG8Q4nbbP5yEN+PkB4ONkYukbhLj54X
	MY6kTgkAGx8Ni+NUayEcg516akhi1jxbt/JyjkFBHSxZ9gvI2tgs3J8PcscqOfm8TlgsX+pZp2/
	IL7YVhmpiXQaD2zcndWyKnhwOKB5PxuNqxng/KU7zksOu6TPuwEQYBfBgQJA2hPHhQ49wFVB5zX
	lCAZpZ6FZlj3og0rRMF3/NFkxWxrc454vveXOKatqsb4pi7+CGFylXlFIV07NaUpvWBzktxm8u/
	+94E1PFHqctzHWZ66/VS6oCk=
X-Received: by 2002:a17:90b:1d03:b0:3bb:f120:3e1d with SMTP id 98e67ed59e1d1-3bbf1204e15mr16677086a91.15.1798615979802;
        Tue, 29 Dec 2026 23:32:59 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:3705::57b:1d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51345725a91.14.2026.12.29.23.32.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:32:59 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	Victor Nogueira <victor@mojatatu.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH net v4 0/3] net/sched: cbs: update all instances on link changes
Date: Wed, 30 Dec 2026 15:32:36 +0800
Message-ID: <cover.1798609869.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series fixes two bugs in software CBS shaping and adds a Python
kselftest covering link-change notifications.

Patch 1 fixes a pre-existing 32-bit multiplication overflow in
cbs_dequeue_soft() (len * NSEC_PER_SEC) reported by Sashiko on v3. On
32-bit kernels the overflow collapses the estimated packet transmission
time and prevents the new selftest from distinguishing stale and
refreshed port rates.

Patch 2 fixes cbs_dev_notifier() to update every CBS instance attached to
the notified device under RTNL, matching via qdisc_dev(q->watchdog.qdisc)
so a noop_qdisc child fallback is not skipped. The code is unchanged from
v3 and now carries Victor Nogueira's Reviewed-by.

Patch 3 replaces the 518-line C selftest from v3 with a 306-line Python
selftest (cbs_notifier.py) using tools/testing/selftests/net/lib/py/,
addressing the v3 review feedback.

Changes in v4:
- Add patch 1 fixing the 32-bit len * NSEC_PER_SEC overflow in
  cbs_dequeue_soft() identified by Sashiko on v3.
- Carry Victor Nogueira's Reviewed-by on patch 2 (no code changes).
- Rewrite the selftest in Python using lib/py (from 518 lines of C down
  to 306 lines of Python) per Jakub Kicinski's feedback, switching from
  TEST_GEN_PROGS + .gitignore to TEST_PROGS.
- Address Xuanqiang Luo's and Sashiko's v3 selftest feedback: support
  KSFT_MACHINE_SLOW=yes with widened throughput/ratio bounds and an
  explicit upper bound on notified rates; record t0 immediately before
  sending frames so reader scheduling delays cannot compress the window;
  create the unrelated control instance between band 1 and band 2 so
  cbs_list traversal skips non-matching entries both before and after a
  match; skip when high-resolution timers (clock_getres), root
  privileges, ip/tc/ethtool, network namespaces, /dev/net/tun, AF_PACKET,
  or prio/cbs qdiscs are unavailable.
- Wait symmetrically on IFF_RUNNING for both carrier off and carrier on,
  use ExitStack so TAP/RTNL fds close before NetNS deletion, and bound
  sender shutdown with a socket timeout and stop Event.

Changes in v3:
- Match qdisc_dev(q->watchdog.qdisc), as suggested by Victor after
  reviewing Sashiko's report about the noop_qdisc fallback in
  cbs_graft().
- Carry Xuanqiang's Reviewed-by for the notifier patch.
- Move cbs_notifier into TEST_GEN_PROGS and add it to .gitignore.
- Require both refreshed rates to be within 20% of 50 Mbit/s, in
  addition to the notified/refreshed comparison.
- Report runtime errors and timeouts as FAIL and distinguish missing
  prerequisites as SKIP.
- Include discovery and validation details in the notifier patch.

Changes in v2:
- Drop cbs_list_lock; init, destroy and notifier traversal hold RTNL.
- Keep cbs_set_port_rate() and add cbs_get_port_rate() for the notifier.
- Use a 12-character Fixes hash and remove the redundant debug cast.
- Add the CBS notifier selftest.

Previous versions:
v3: https://lore.kernel.org/netdev/cover.1798346362.git.zhiqizhangg@gmail.com/
v2: https://lore.kernel.org/netdev/cover.1798096720.git.zhiqizhangg@gmail.com/
v1: https://lore.kernel.org/netdev/20261223044948.5912-1-zhiqizhangg@gmail.com/

Testing:
- ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- W=1 net/sched/sch_cbs.o:
  0 warnings; objdump confirms cbs_dequeue_soft() uses 64-bit umull
  before div64_s64() instead of truncating 32-bit mul + asr. No 32-bit
  runtime boot test was performed.
- arm64 W=1 Image and allmodconfig net/sched/sch_cbs.o: 0 warnings.
- pylint --rcfile=.pylintrc tools/testing/selftests/net/cbs_notifier.py:
  10.00/10. ruff check: All checks passed. emit_tests lists
  net:cbs_notifier.py. checkpatch.pl --strict --max-line-length=80:
  0 errors on all 3 patches (shallow-clone Unknown commit id warnings on
  patches 1/2 and MAINTAINERS notice on patch 3).
- arm64 QEMU (9 cases against the same final initramfs):
  - baseline (unpatched net base c7e9456f54e0): FAIL (exit 1,
    pass:0 fail:2); NETDEV_UP band 1/2 8.598/49.789 Mbit/s (refreshed
    49.518/49.861), NETDEV_CHANGE band 1/2 8.579/49.682 Mbit/s
    (refreshed 49.730/49.846), control 4.964-4.988 Mbit/s.
  - fixed (base + patches 1-2): PASS (exit 0, pass:2 fail:0);
    NETDEV_UP band 1/2 49.721/49.863 Mbit/s (refreshed 49.753/49.821),
    NETDEV_CHANGE band 1/2 49.716/49.793 Mbit/s (refreshed 49.737/49.761),
    control 4.964-4.991 Mbit/s.
  - slow (KSFT_MACHINE_SLOW=yes): PASS (exit 0, pass:2 fail:0).
  - highres_off, missing_cbs, missing_tun, nonroot: SKIP (exit 0,
    skip:2 each).
  - stale_speed, command_failure: FAIL (exit 1, pass:0 fail:2 each).

Zhiqi Zhang (3):
  net/sched: cbs: fix 32-bit overflow in packet transmission time
  net/sched: cbs: update all instances on link changes
  selftests: net: add CBS link change notifier test

 net/sched/sch_cbs.c                         |  48 +--
 tools/testing/selftests/net/Makefile        |   1 +
 tools/testing/selftests/net/cbs_notifier.py | 306 ++++++++++++++++++++
 tools/testing/selftests/net/config          |   1 +
 4 files changed, 335 insertions(+), 21 deletions(-)
 create mode 100755 tools/testing/selftests/net/cbs_notifier.py

-- 
2.54.0 (Apple Git-157)
