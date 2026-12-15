Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360893;
	b=d4/S4RqdvgmUZPUX8rwXvjGoA+ouFjN2AsZKVe+IpSE/Mo42SgFll27vTP/FJk2GlJS2
	 //lGEZATDJps8n00u/YTsPgIc7Z309221Vp5prnZhw5wwv/JETdMq48sVs0I1BBg5NV4J
	 LITiwSnt3Z4pXR9Q6InYnBmetldZKubJyY/mde6H+KKJecJjnmhfw82pH2na+jl8V/YG/
	 W2WQUC2SyhRBfRmF6pL8ebCs/gp5FJ0nYT84EpqBwYoM3PmqrbkpfEGhMRkbUSDQG9GDQ
	 TjPYOzGGwDWZTcrUjCiVlwcUjvUjOlOUUc8AJ1SiYO3Aj6FM7inPhP4Vn0AIDa+nygg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vqu6VaszAz2Qw8vPQozzCEjAkGOhEYpY3iZnLVO8ckE=;
	b=FtUrJ//hBy4t2Zp34IJQ6+BIJEN57s5fNtwnCFZPCsBTzRlFfcGrfrmEEXUOuR54YF3c
	 wsLamy1UZRVc3TkmYzrsaKkQAx5RvRIb6/+MteXF1G1KwBdYhqardjUrnnYaEd06UEYOf
	 d/8hadvFFSsOVitxv3luLY5WQ8pLE/LHBpk9XJxir09+wenl7cj+n3nxHAd+JlsonNS9z
	 /IBuc3HynEli5o2SX7BYhE4Z8PRdPZF+K+qnkgp1/8mCLcxfz9YyIiiCP9ctomxuBkWLg
	 iGWdN1Mer0SogVF2xAX8NE+fb0MqjFo//m4uwUhZSb/7tmxcLdyS9JB26cHyspj4y6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFSHT6mG;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EDC606A324
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 18:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EDC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EFSHT6mG
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e62bd929acso567589b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360891; x=1797965691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vqu6VaszAz2Qw8vPQozzCEjAkGOhEYpY3iZnLVO8ckE=;
        b=EFSHT6mGx8wRDT4LdrJLW3o9V2jmlBstjOsyupw/K+4pxEcD0TIMRdNBXMgrv+WM+y
         OqXEp4MVF53PDBkKXMmewn2tnv6HdizqboSnMa7avLd9heIH06AzG/7802UAHjritduy
         F0fhz3IXnVgO6UkDP3Lp2KtlFPYxj2acT2rI4z90/Tq7A8bt/JqhaIC805lSW6FgEn1G
         k/Y8mivX8JfH6Lr+lsemieT8Spqt0S6VK5eRAXuwIEVby/+lj1eVb3pO+vgN/MOVycBF
         9aaoPr/st0V4eucldlE6qAXsc0fYtAIBQHdRlEgKAWVVGQRnEATRYjf/y3xfRwatvL7k
         jynw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360891; x=1797965691;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqu6VaszAz2Qw8vPQozzCEjAkGOhEYpY3iZnLVO8ckE=;
        b=IeSqj7n9SFG5TkFBuyq4z4lPr0JyrJTrXZnpRpesc14ikiJ/H2si1SoAjomvX2J36V
         zOjqPPCUi++t35qlopEzE1OL2OVKvaTyZ23QyP3Taf7rd+COXja95vuResB9JXA2GDBV
         2jaS+LLys8RKpxHdX9l3kyA6mZJcKNT0ofUTmzgkcH0uVBt4qOGcL1F0PoTASXfbFwyy
         jTMXnYSVVbqq9xiQrM8TZLWyfI5q3e5uiwIKyMAQBLNWOxlah2miM5BDNCW26Ob9DLUI
         HxoGh27g2uiM9wntcqTLtpCYCGtsENjLaud1XDpWgcKjHaHfOT179p/ac3YGk3S/vRme
         Givw==
X-Forwarded-Encrypted: i=1; AL+hErFTykwGv44zONY/Z/7WC1BdU6DhMF2clvxAkSgAv2zNQIwVjNUaEUkdrxOezftxBfpZRL4oqHKEdH+JluEK0cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnpHxx3A5j6fr6F2wGCwrHqbkoGla1O776HZam/c73wX57VZ0Z
	FG7GD2rH2YduihVt1kw4sUDPyVYt2tqRyD7gxoSswDnK8aGMTqcs2mBD
X-Gm-Gg: AZFdTZds08xWllerCCcyfGCRPItecu6MGsHalnR03eUmyZN0Z03L0PacQQQNKglkX9v
	jMhXRrfJGXid9bYy0SsDRMrLUACzgR2o4tL0ydX4qVaqvxMDyFjOGqZflD0dg2UkU/FYn1ZWTls
	YgtxIveF7nOd3n1b/APAICMiMzycQKuM7AYlS4NbP94wDit6zu6FzcauaMqV6aJ6IeftM/Fzz7u
	HCUggLJhrpiKCQvhcV0JpJRcnH6K4MFBDEP8wySwCkkH1mRRkBTFfFkhQ/wOqlwkBBmThsgDUXd
	RCFT1GfRdLzLMhKe685mV1H5/zzXXp73U97jMhYIo0EZUg1v2Egc2Iud+uURkOQ0Rj+bhK1I1CP
	VS7zizGOctmyzxHZtw2uWMNPX6sqX24gxuFPwYapB8T9xhvhY8KthLw82IQ5bNw8p9zE29XHSxo
	3Ct/D7PrS7upA6JCuSeL3Kow8Plq4MH4RrSt2NkrY0dzrzGj64zYWiF1XcokEBT+D7t4IwQ+M0R
	WJCcnhL5Osk/QNNfgq0+5LqZb6Ug9UufZePiEWFnz3fal3iBQfQh++IZqhuDLI+o+Tb0WP5MsaX
	dHhDBJknmpsK6IFGPT66971eiiKSYzl2WaHZ770ot3R6An9MvH7OWiFyVNHHYGndQae+uySxi4E
	ENvIAmRutvPbiHHVpA86H9q0sEy0=
X-Received: by 2002:a05:6a00:4514:b0:8e1:128:425d with SMTP id d2e1a72fcca58-8e9eb2a2be8mr8803111b3a.59.1797360891118;
        Tue, 15 Dec 2026 10:54:51 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:54:50 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v12 0/4] net/sched: sch_fq_pie: add per-flow class statistics
Date: Wed, 16 Dec 2026 00:24:30 +0530
Message-Id: <20261215185434.389210-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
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

FQ-PIE runs an independent PIE controller per flow but exposes no
per-flow statistics. This series wires up fq_pie_class_ops to expose
per-flow AQM state (prob, delay, deficit, avg_dq_rate) via
'tc -s class show', following a similar pattern as FQ-CoDel.

This patch series is accompanied by a companion iproute2 patch series that
will be posted on net-next as well.

Both the kernel and iproute2 patches can also be found in GitHub:
- https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
- https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats

---
Changelog:

v12: 
- Addressed Sashiko review comments:
  - Addded doc strings for type variable in tc_fq_pie_xstats.
  - Revised commit message to clarify iproute2 companion patch's behavior with older kernels.
  - Removed WRITE_ONCE() macro on variable vars.accu_prob.
  - Added WRITE_ONCE() macro on flow->backlog.
  - Clamped flow->avg_dq_rate to U32_MAX.
  - Updated tc-pie-xstats doc strings in tc.yaml to reflect the clamping of avg_dq_rate to U32_MAX.

v11: https://lore.kernel.org/netdev/20261204190143.633361-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments:
  - Made use of WRITE_ONCE() macro on per-flow variables: deficit, qlen, backlog, vars.accu_prob
  - Updated tc-pie-xstats doc strings in tc.yaml
  - Updated the commit messages in patches 1/4 and 4/4

v10: https://lore.kernel.org/netdev/20261109071017.438478-1-hemendranaik@gmail.com/
- Update Documentation/netlink/specs/tc.yaml for fq_pie

v9: https://lore.kernel.org/netdev/20260928043358.6866-1-hemendranaik@gmail.com/
- Add a blank line between structs in commit 1/3.

v8: https://lore.kernel.org/netdev/20260922205924.32173-1-hemendranaik@gmail.com/
- No code changes since v7.
- Reword commit message to reflect usage of div_u64().

v7: https://lore.kernel.org/netdev/20260919060125.38063-1-hemendranaik@gmail.com/
- No code changes since v6.
- Rebased over the latest net-next tree and re-submitted patch.

v6: https://lore.kernel.org/netdev/20260917204225.275251-1-hemendranaik@gmail.com/
- Address Sashiko review comments:
  - Revert the fq_pie flows range to [1..65536]. 
  - Also drop the accompanying selftest 83be change.
  - Compute the per-flow delay with div_u64() on the full 64-bit
    nanosecond value.
  - Widen avg_dq_rate to u64 before scaling it by PSCHED_TICKS_PER_SEC.
  - Document the 36 to 64 byte xstats growth in the patch 1 commit message.
  - Fix selftest 83c0. The ping payload exceeded the TBF burst so no
    packet ever reached fq_pie, and the missing -W left the run waiting
    out ping's default timeout.

v5: https://lore.kernel.org/netdev/20260902035231.81866-1-hemendranaik@gmail.com/
- Addressed Sashiko review comments:
 - Omitted .tcf_block / .bind_tcf / .unbind_tcf from cl_ops (statistics
   only being exported; filter attach to fq_pie is now disabled).
 - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is a direct
   struct member.
 - Limited flows to [1..65535] so per-flow class handles fit in a 16-bit
   TC minor.
 - Rewrote selftest 83c0 with TBF + fq_pie, ping traffic, and
   matchCount 1 on per-flow stats output.
 - Updated selftest 83be for the new flows limit.
 - Dropped the tools/include UAPI mirror changes from patch 3/3.

v4: https://lore.kernel.org/netdev/20260727164056.106203-1-hemendranaik@gmail.com/
- Fixed unaligned commit message; moved typo fixes to another patch.

v3: https://lore.kernel.org/netdev/20260630183702.170798-1-hemendranaik@gmail.com/
- No changes since v2.
- Resent after the previous submission was deferred due to the
  net-next tree closing during review.
- Updated corresponding iproute2 patch in response to review comments;
  kernel patches unchanged.

v2: https://lore.kernel.org/netdev/20260614125000.6058-1-hemendranaik@gmail.com/
- Addressed ABI backward compatibility issue for tc_fq_pie_xstats.

v1: https://lore.kernel.org/netdev/20260531125314.22492-1-hemendranaik@gmail.com/
- Initial submission

Hemendra M. Naik (4):
  net/sched: sch_fq_pie: add per-flow statistics via class ops
  selftests: tc-testing: add fq_pie per-flow class stats test
  net/sched: pie: correct tc_pie_xstats field documentation
  Documentation/netlink/specs: tc: describe fq_pie per-flow class stats

 Documentation/netlink/specs/tc.yaml           |  57 +++++++--
 include/uapi/linux/pkt_sched.h                |  23 +++-
 net/sched/sch_fq_pie.c                        | 110 ++++++++++++++++--
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    |  27 +++++
 4 files changed, 193 insertions(+), 24 deletions(-)

-- 
2.34.1

