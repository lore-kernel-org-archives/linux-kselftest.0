Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095184;
	b=SWHaKhmen/PscCNBK43Ohfu3rkFmMiFmxoi3qf3lGQB18Qa5aDeNTE25OQdlmGMSe6mr
	 b5RRCgSvxNn5pUKHIpjtjX5iCt/KXJaDJsWP+M7uhNtb85VIW7LTUXdS3p4REuaXr94XS
	 MTlhhwhmVqgUhloEfedCrL/pThyEtihNaP2ZOOsrCjgtAejrdfj5OvzRWVcUspKg6amDA
	 ZcTRaDMBb93+tDUzUO+nMtrKhJ7SNkRX7Ek8U6oFFdP7bQ++9LEJrKNu28r9Qo7ZnnS5+
	 bJVnvet1GtPWMjEQSc721dTkdno9e2aAjy0No2td5P5APzDr7d8JyUCvtX+Vw2htM4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
	b=PBn+fptiiclQFBdThkmms6Bahoxbh2e7rtBy0kjRgfZEZkMv+2P7QweOMV7/eEOf1Js3
	 O+/S8iITzV3cWqhMlYoCxYIq2aN1/qdltubOMj5v2INHQ7eeK0OiTNgTyPx/VuB6dYG93
	 dwwQFF88W7K5sxlvqBbJjoRsxWBKNCzRIM4Osgz+4Zjvpm4qxz6sYtMIjBXEq7SroHAOP
	 phc8/P9fuqzVrrKLWt0IB8D94j33MGQHg2TtYpkT8vfrcWz4suoOXP+qVGzMmudKp3yHe
	 Pg/yyazCBTCpNQ9C+800AQ74i1PU1Rr7VhKuoDJLyMFFqbdwXp8yIWhmYLK4J6gDCUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heRo0KDN;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97491606A333
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 06:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97491606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heRo0KDN
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd8fd40c89so742386137.2
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095182; x=1798699982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
        b=heRo0KDNorC37wN3D1rpyzYJeKsOcxyUK5/wouvuSWN1vELt1z1Uy/LNo/lgCyddmy
         4cGk3uqUj50WCMa61QmP3ofyVfl/Os3bj79ZwULIZZEVvcm5cOTUSwFdw0WFIpquMPsz
         8mtvLPXOUpe3ARW1rKGF+gP3SDb4A+Byp9A59PzlEJa+QwHZHoo71LNOZjO6eEuY3K7B
         peSkZ+iUm7M5lFYgTm98fFlqY1bpGWXljMQb2Mbu62CpAK9yZTaNJeopX/Ck1h59l3FN
         zCBCuf7Nmrn1DpC9NHVySlBLjiGia7wbKHm/myrI5Ux7CMSGvRz/qz5OcrJ1SsRF5fA1
         GXDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095182; x=1798699982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
        b=jHHDHa3J29NKuRTAu8KTPB+IYb8LBWBWKg3ozg9OunTt3dkp/5nBlfGt+t6bYi1GwP
         RpCZXaK8usfu4zcu6O9S9zyQmbp1Nd3ndJf5kUI/jHGVgLQumrL4yStUsVvJRvPtkVsi
         xBRVmTP2IcqkLv/Di9Cx9+FlIty9CD3/sSjub1uoC7+E4BV1EyTSvztE1Zs71SlN4eMP
         X33xfN/UrbUxhc2RPaNLsFEoWceLir+edTce7QkU4R38/2bsHtcceaG0qnzSN+bo2u1U
         78AEVTgD5IPu66OodJwtLjM2IRCzZPdy/OM+73qSSzrkdVhdNJnPG51h0Ow22FadzvaE
         C0kw==
X-Forwarded-Encrypted: i=1; AL+hErFJEq9jzWkkjhfBwvg44ATgWLdUBklFDIohvmdrl+3o8ESi0zw8WdbHC6UsUzVUM8cPUEHTL3tSOKdj2h2KpEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcDgwkKIpUT6vKvYZ/UpsOJyDSw0Iw/nY1LeN4Oh8mRotF2EFC
	PUbBF6CzNjqhQDCU66wLssPGhyXT64uhci4Qji1N3tY8EgJnrPCM+y2Z
X-Gm-Gg: AZFdTZfUcpXHuSYGcZaTM3ey3UqKAnLiRFld3x3z925b8gWWfRaUGTCaC49Q1qc3MRF
	D8uiE1lsBiAlUpRvyOGqZZSWOmVujmrOHAQ2NVih/QeJz9FED32m0leeAc5GYzCq1y/PHL+Z/NK
	6Q+cV4/RuVQpyB1qt5zP1WipDW87LPgl+fhg04EVgJyM0/kjaNBXIdIkTLDKQKPrlQqO3jrNjb+
	wGQP6Urjtn3EwNcomUmiNqwOB+3FNKNBAKJAfPR37dWJL4B4sbOwFh+6/QDQtx2THkJMPwYoi8I
	mvCA5p91n+K/xjP1Maf2glehXL5Y9PboAFI02fE3yvVzxFwuU5suUEDjN3SEK7EuoN9vSmNss/1
	qGxwGealEwgg7BYWnCKwnOrpJOEs3emXQgUJVmdDHJpwuj9t/SxSmnljZWpSVnwAux4hOHqPtkq
	WiR+y9qOuGMR9IdQbfWXQsvERMw8PTI4hP2a5I8tbJm3KFbuVgODzfTv3g7DGFry/ZLbX0DIF3r
	XV/VuaXN0uDqNzPM3FqZ7SHZA/aXe8RR2ZFc1I1PYPDS1x9NDbzT1sTIs5cOPGk66Z1nbgGbWXV
	mcC+OTgEAh8/pAuU5UA91VrhmkrpxbNvskpC56gTdBPxGB9RtiCqBVyszcwZZD+ItYKJkGF53xf
	r5pKWZQ==
X-Received: by 2002:a05:6102:441e:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7ddc005bf57mr2887877137.29.1798095182356;
        Wed, 23 Dec 2026 22:53:02 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:01 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v9 0/4] net: openvswitch: fix a feature leak on a failed change
Date: Thu, 24 Dec 2026 01:52:42 -0500
Message-ID: <20261224065246.3615325-1-houminxi@gmail.com>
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

A failed OVS_DP_CMD_SET can still record user features without taking
the tc skb extension reference that OVS_DP_F_TC_RECIRC_SHARING holds.
Separately, an upcall can pad a non-linear skb if two reads of
user_features disagree on OVS_DP_F_UNALIGNED.

Patch 1 reads user_features once for the upcall. Patch 2 updates user
features only after the fallible per-CPU port-ID update and keeps the
recirc bit and its reference in sync through one setter, including the
new_vport() failure and old-version OVS_DP_CMD_NEW paths. Patch 3 moves
the remaining three lockless reads to READ_ONCE() and updates the
locking comments, split out as its own patch. Patch 4 adds set-dp and
the regression tests.

Paolo's v8 2/3 review asked for a separate _ONCE() patch, plain loads
under ovs_mutex with WRITE_ONCE() on writes, and reverse Christmas tree
locals. The setter and clear helper in patch 2 already use plain loads
and sorted locals. Patch 3 is a separate patch in this series rather
than a standalone cherry-pick, since it relies on patch 2's helper and
datapath.h text.

Link: https://lore.kernel.org/r/ec046c91-279b-410c-8bdc-1a08869fea38@redhat.com

The failed SET was reproduced on the unfixed kernel. The upcall race
was not triggered on a running kernel. Readback tests check
user_features, not the internal static-key counter. The kernel and
modules were built and tested in a virtme-ng guest on net main
c7e9456f54e0: all 22 selftests passed, including dp_features,
dp_features_recirc and runner_helpers. bash -n, py_compile, shellcheck
(no new warnings or errors) and checkpatch.pl (--strict
--max-line-length=80, 0 errors and 0 warnings) also passed.

Sashiko's Low review items on v8 and Paolo's review mail were the inputs
for this version. An LLM coding assistant helped draft and review the
code, selftests and messages, and ran the build and selftests. Review of
the final patches and DCO sign-off are by the human submitter.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v9:
- Split the _ONCE() and locking-comment changes out of patch 2 into a
  separate patch 3/4 (Paolo Abeni). Series grows from 3 to 4 patches by
  adding that new patch; the series name and the other three subjects
  are unchanged.
- In patch 2, use plain loads under ovs_mutex and sort setter locals in
  reverse Christmas tree order. Use READ_ONCE() only on lockless
  readers.
- In test_dp_features_recirc(), test rejected 0xc sets with recirc clear
  and set instead of setting dispatch only with recirc set.
- Do not register datapath deletion when add-dp fails, and propagate
  cleanup-registration errors. Run SKIP cleanup for all sandboxes via
  ovs_cleanup_sandbox(), failing the test if cleanup fails, and drop the
  per-test manual ovs_exit_sig() calls on skip paths. Keep suite exit
  status as SKIP when only the helper test can run.
- Add the host-only runner_helpers test for the runner changes.
- Rebase on net main c7e9456f54e0.

v8: https://lore.kernel.org/netdev/20261216104013.2701388-1-houminxi@gmail.com/
- Shorten the comments and commit messages following Aaron Conole's
  review. Use ovs_fail() for test diagnostics and fold the feature
  lookup into the check.

v7: https://lore.kernel.org/netdev/20261127173039.ovs-features-v7-1-houminxi@gmail.com/
- Clarify the upcall and reference counting comments. Propagate the
  add-dp exit status in ovs_add_dp().

v6: https://lore.kernel.org/netdev/20261124145033.627044-1-houminxi@gmail.com/
- Split the upcall fix into a separate patch with its own Fixes tag.

v5: https://lore.kernel.org/netdev/20261118065435.2367014-1-houminxi@gmail.com/
- Use an empty per-cpu-pids attribute to test a rejected SET.

v4: https://lore.kernel.org/netdev/20261115163134.3202677-1-houminxi@gmail.com/
- Report test failures outside the sandbox log.

v3: https://lore.kernel.org/netdev/20261110174651.972936-1-houminxi@gmail.com/
- Use one setter for the feature bits and split out the recirc test.

v2: https://lore.kernel.org/netdev/20261108123424.2825403-1-houminxi@gmail.com/
- Skip the recirc check only on EOPNOTSUPP and update the test config.

v1: https://lore.kernel.org/netdev/20261107113403.797779-1-houminxi@gmail.com/
- Initial version: failed SET feature update fix and selftests.

Minxi Hou (4):
  net: openvswitch: read the datapath features once when sending an
    upcall
  net: openvswitch: do not record user features when the change fails
  net: openvswitch: annotate lockless user feature readers
  selftests/net/openvswitch: check that a failed set keeps the features

 net/openvswitch/actions.c                     |   2 +-
 net/openvswitch/datapath.c                    |  66 ++-
 net/openvswitch/datapath.h                    |   6 +-
 net/openvswitch/vport.c                       |   2 +-
 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 497 ++++++++++++++++--
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 +++
 7 files changed, 592 insertions(+), 51 deletions(-)


base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.56.1

