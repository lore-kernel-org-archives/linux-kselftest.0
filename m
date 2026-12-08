Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765842;
	b=4bmywa9XG9yZBVp3F715iuRiSGZ3+IdACHmLu1IIiKLHQvoi7LRxt4qW1Z6GOuXa/NGL
	 yTshJePEvgkidVSDeUJZtcGU+Hp1szqlHZXyY2qJhOylsxfJHEkSa3+4QS2ODLmdXFJr6
	 RqcDYnO7uqDu1HIj/7BFSzl++I+Uk0FCqo7Cac6vk0XQ6Vmi2d6dt9+FUnqOYBwokMiZh
	 jU2KTqCSW3JeFTaTCql6aw86/V/eMWYwnT3CLmUzFdyIS1Eua7TdqNr2o7X9tqLGH090Q
	 LsDxtkwAg9oMpD/n+Jyyi3BNYVtoluzNLj414+7Bc5y+3CBdfBAU84gfLOuJJVhYVtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765842;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
	b=egCsI8nvFIXiJT6jA6pFduCmFVqvZkuND62aDjr6+HSSjHLpiF1b7Js3g2frPUlslD6q
	 7FYOI5sXIhu58ZPuhRjGJDzEfti7cFczomaDwQz/OVND1VXw647K+fkUvrbOH2yq67/k1
	 fnrg3o5UIvU4WdbTD/83rvleFP7dQacuL+c6LoV1YDu3Ot2SdITt9GUEu+5vHsK8Vugve
	 M/QdtjYi0kS/boccjY0ULwF+BD/JYtMIi6byWfGgTzHqLZtzLbFmEJPOj9m5jg0RG2XVQ
	 E52zGY/i1QBz52319pP/heQU2MIn2+h4Lj7pVMoGhM3cxfgtikHcAhKmcsAVfc6CuSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aEKHdKSC;
	arc=none smtp.remote-ip=209.85.219.99
Received: from mail-qv1-f99.google.com (mail-qv1-f99.google.com [209.85.219.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC0F606A330
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 21:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC0F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aEKHdKSC
Received: by mail-qv1-f99.google.com with SMTP id 6a1803df08f44-921d97dcfddso3234086d6.2
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 13:37:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765840; x=1797370640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
        b=0c6pa34J+diklU5E6qdZjPz0/wFR7vk9zlkHKV9PvDQE8wdtmSdhf8g9dhJblURhKh
         LxZGS3ZKrrMgxlpCRgwH3Om+mkQxluSxUyKwPFboBlgOHJa7ZsF9ZYQDVVdLvWjOLIjq
         HQY5U8V74WKwAS7tF21sMikvSxjK85FSn+ouCyGOFBYlF7dnlMEg8lvbrsVoJDjcfXYe
         fHJ6mrX8+d38eTSX3srRNTB5GHVgIBgyv0Cmz1gv/AW8I/+oAnj6JtTqC1kv7b9Bz9QP
         x30IPrhYpaYOaihZxQpExGVLLvG9m1DAoMmoCWF7fzS8eKS8MoUWyn+c4ZRSPkz+xFrC
         7rUQ==
X-Forwarded-Encrypted: i=1; AL+hErFQC3UF8TFpdeo/DAD0tVI38Ov79+3gRpOcS9iC2dUJ01aMcUJd5CE3ch6H/7y0Y/bYHK1RSsZBk3G/Ov3evJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIMOFHP16kbVAJDpn/3IQGdvjsjMA3Cjo1CZ1KU8DQ/vBp8zT7
	+mv4LfBX/z/eAkNETplaVUJxa4cHZYDJetAwJaVviwEhdiCd+fjvvyEXYsRcyLV8DToOwGUPtxF
	Eqi78JM6tVvPAnoKxUj7NkdmR6UUofZ/hC21nNEqYYK+0LKCPtPytIWXr3m6a//MiekFjVOOTSY
	y424KHxUsNjh+cHYMou+C8c/ez/GiepVz5rkPGI1tRIF0o/zU/1IYNDbzxDMNpj/0s9p7lIy/gD
	KuNO9Zf25dPTEdMLPKkgYRY2Rxk
X-Gm-Gg: AZFdTZdD3EqSelRkSygFf0+x0mOJitEieTbAKJLFqkHpih2zmrM32Fx+J8V7TYnuRu4
	BJJG1hNIDwAe7gMjOXwwyUKoIvLSxbynF+vSynaHohOwZpplcarOm4IS0srIaxfiZGn4bpwaFE8
	SwpbkZgdYgqGRYnooD2dFv4PIieuW+a3kAkwQSDlVAwy1RNwrJzpKOqHwTgj6gUnDFAtpEy4m8g
	uW9j/e8ycTQm4Xx/KibB1Yhd3YWypZO7S34dm2fJBFH3dPP6/bIUJANE5JP+GLIWI9jjKDIAipE
	bj8nv8QfsoE7MS9zkNiQIQBzBDzNZBRrk9eUUAJ9ZOqC17PwSyG8IX39ZNta0dna5lPOqMlVvKs
	xorJaOdTu92nDvxAp4OE55IiKR2S03pQgyxfl65M3sSubqOE4KXPdrZW4zd9xglFjI0BStAS7sD
	lKhGwXRlsw56b+fAFhsYZfSaC+2ph6U3D45T31ThP4
X-Received: by 2002:a05:6214:4115:b0:921:d850:34cf with SMTP id 6a1803df08f44-923c36c849bmr7507456d6.44.1796765840207;
        Tue, 08 Dec 2026 13:37:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-923c2f3cb68sm69866d6.3.2026.12.08.13.37.19
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:37:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so348795c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 13:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796765839; x=1797370639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
        b=aEKHdKSCnntIFGTpG5Vam94B57fPBgw1No7LdV0N3pXZamMjb+hytYeGKtmwvAvYh1
         RYO4DE1z/lrqCKLEJbpmLZEvyuShPlohDKHIgoe1kPo0UciTZdD11R8jfYmpr3Dak2qn
         Zju1+V1REgP8Yr7Cu4+IE5a4borq7PaArw3Bw=
X-Forwarded-Encrypted: i=1; AL+hErEf8PEv1YFYzcBcgb+o2ccC7EtqWcA/CLD2ncy+LcAyhIh//K0MtWd2U7D7LAfxTD9uschtqYNrGWPGM+IVJDU=@vger.kernel.org
X-Received: by 2002:a05:701a:c9cc:10b0:1b5:d170:665b with SMTP id a92af1059eb24-1b5fe88d9aemr308592c88.40.1796765838650;
        Tue, 08 Dec 2026 13:37:18 -0800 (PST)
X-Received: by 2002:a05:701a:c9cc:10b0:1b5:d170:665b with SMTP id a92af1059eb24-1b5fe88d9aemr308571c88.40.1796765837983;
        Tue, 08 Dec 2026 13:37:17 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm1135430c88.13.2026.12.08.13.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:37:17 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Angus Peng <angus.peng@broadcom.com>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	linux-kernel@vger.kernel.org (open list),
	linux-kselftest@vger.kernel.org (open list:KERNEL SELFTEST FRAMEWORK),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH net-next v2 0/2] net: ipv6: add strict RFC 4861 6.3.6 default router selection
Date: Tue,  8 Dec 2026 13:36:58 -0800
Message-ID: <cover.1796431651.git.florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for strict RFC 4861 section 6.3.6 default
router selection along with a self test to exercise the newly added
sysctl knob.

Changes in v2:

- Patch 1: rework the commit message, the code comment and
  ip-sysctl.rst. The mode is now described as RFC 4861 host behaviour
  with the RFC 4191 "assume reachable" rule turned off, and value 0 is
  described directly instead of as "upstream behaviour"
- Patch 1: document the scope (every route with a gateway, gateway-less
  routes are not ranked), that INCOMPLETE ranks below VALID, that
  router preference only breaks ties, and that ECMP siblings are
  selected by flow hash without ranking or preference
- Patch 1: document that probing is suppressed in strict mode, so a
  failed router is used again only after an RA with a SLLA option or
  an NS from it
- Patch 1: sample the sysctl once in ip6_pol_route() and pass it down
  as RT6_LOOKUP_F_STRICT_RTR, drop the per-candidate dev_net() lookups
  and the early return in rt6_probe()
- Patch 2: the test was silently skipped in CI because the link-local
  address check could not match; fix it and print the reason when
  setup is skipped
- Patch 2: use nexthop objects so that the two default routes are not
  merged into a single ECMP route, and write the out-of-range value
  through /proc/sys
- Patch 2: add a VALID versus INCOMPLETE check, skip the preference
  and probing tests only when CONFIG_IPV6_ROUTER_PREF is missing, and
  fail rather than skip when the positive control does not see an NS

v1: https://lore.kernel.org/netdev/

Angus Peng (1):
  net: ipv6: add strict RFC 4861 6.3.6 default router selection

Florian Fainelli (1):
  selftests: net: add test for ipv6 strict_router_selection

 Documentation/networking/ip-sysctl.rst        |  46 ++
 include/net/ip6_route.h                       |   2 +
 include/net/netns/ipv6.h                      |   1 +
 net/ipv6/route.c                              | 120 +++-
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/ipv6_strict_router_select.sh          | 551 ++++++++++++++++++
 6 files changed, 718 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/net/ipv6_strict_router_select.sh

-- 
2.56.1

