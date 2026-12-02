Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201215;
	b=ZZ+xCBIXG478Iu2N9txCkI7j8FtqqtNdjHfbjDcR7YhmwnThYWvqXeaC9vYj4RT1PSQI
	 SuFHlXGOGkypv6cYOlsKMTXbSw3MPGbCKiQEQBmlJfNhWWsmAEISJ71z8imrFNj8anToF
	 Q5A25183X70ox+N/0jkp+kMHM5hEsu1puEat2EETH+gF7BtrIUvELYQPMt8s4GXCsX6Ja
	 5crx/+Tn8p3YEJhVUWM7AZnVb36AE6EvEdwF7WFT8sIPxxfrgKg/od4Tp3oha5k4UjwAe
	 aF51LSKSW9Wmott+c7ckD1omGmijFCjMaD7WmiUjkFCuC7Bvn1qjgVvCECMjbjDCWgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201215;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=9YRla3sELBsStxzPzKY7OvrunMXNJ4ZWRcFRjoSyh4c=;
	b=XzrH7EE0W4XVHx9rw4fao28QLsfAlUQ85ckcZTv25v32ti0E2gR/mOs8pjwsboO3E/HI
	 CvzbS2q+pkTUIbueXxX5DjNPht8abNHt6wugmbxmrtVizL7pOuVSeM6B4TZa9gkFxIDDc
	 s4rNtFfLdeb9hNVvn7reFcToRSPEoLQuLDuG90bBcqF+ja4OlrnVSroz21RSDdpm2slu5
	 WVke180QIayyhgK+C7XPByu8ne2cLcYzrexTqBI3Oo0s7gCXw96fACmt9g5xSt0Y88sMx
	 FsmkU7/15w7hz4rREfHuoPiGjMXlIJ8xrLmpfLdwZIe1G4933hWZHjbmpUXlzMYwjXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qH1bkxw6;
	arc=none smtp.remote-ip=95.215.58.121
Received: from mta1.migadu.com (out-121.mta1.migadu.com [95.215.58.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AEB606A692
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 08:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AEB606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qH1bkxw6
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nNYSPhGNzHBfwV3SjmQpwuDor94FAgbS1ZdAUgY28lg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201212; v=1; x=1796806012;
 b=qH1bkxw6ITPd1vYSYDVkoEyOdX94UuS9WBGDwJUk0wGYLGWTSc7hO5rFI4CsYs6ccvibizDk
 7VMs6cCydYaVLNsSKhD48nQv1x3JVwF5Zrou0wsOwCmB4/o/LcN/aVPYUWps9+z/uHo12AAd5vV
 oqxTSxnqWcQbYoUr1FL1lBcY=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f0dc63d3b0bec59c;
	Wed, 02 Dec 2026 08:46:52 +0000
X-Mizu-Trace-ID: f0dc63d3b0bec59c
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next v6 0/6] seg6: add End.X PSP flavor support and
 selftests
Date: Wed, 02 Dec 2026 16:46:26 +0800
Message-Id: <20261202-srv6_flavors_endx-v6-0-4e50b828e702@kylinos.cn>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33Q3WrEIBAF4FdZvK5FzfjXq75HKUvUSVe6mKJBs
 ix594oX7ZaEXh4O880wd1IwRyzk5XQnGWsscU4tqKcT8ZcxfSCNoWUimFDMCkFLruo8Xcc653L
 GFFZqwVjOVZDMA2lzXxmnuHbzjSRcaMJ1Ie+tucSyzPnWl1Xe+3/cyimjEBj3THrQTr9+3q4xz
 eXZp85V8UNwxuwRIRoh1ej1ZAYzAd8Rwy/B+eEVQyO85Vo754JVckfAI3F4BTRCGPDBgQFE3BH
 ygRDqiJD9F0YMAtEDgz/Etm3fpqqdYMkBAAA=
X-Change-ID: 20260922-srv6_flavors_endx-9489116d50c4
To: Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

This series adds End.X PSP flavor handling in seg6local and extends the
SRv6 selftests to cover it.

Patch 1 splits the final forwarding step out of end_flv8986_core() so
RFC8986 flavor logic can be reused outside the End path.

Patch 2 uses that to add End.X PSP support through the same
end_flv8986_core() path.

Patches 3-5 refactor the PSP selftest setup/cleanup so flavor tests can
be added more cleanly. Refactor test_kernel_supp_or_ksft_skip with
checking the route really add the flavor.

Patch 6 adds End.X PSP connectivity coverage and updates the selftest
policy parser to accept an explicit action field.

The goal is to make End.X PSP behavior consistent with End PSP, while
keeping the selftest structure easier to extend for later flavors.

Run all srv6 selftests on debug kernel. All passed without error.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
Changes in v6:
- Patch 03: sync the variable format with others (Andrea Mayer)
- Split the kernel support checking changes to a new patch (Andrea Mayer)
- For patch 06 (Andrea Mayer)
  - update commit description and function comments
  - use exact route for setup_rt_unreachable
  - use the new check_kernel_support function for End.X PSP testing
  - some other minor changes
- Link to v5: https://patch.msgid.link/20261126-srv6_flavors_endx-v5-0-4d8232eec404@kylinos.cn

Changes in v5:
- various fixes and updates on patch 5, suggested by Andrea Mayer.
- Link to v4: https://patch.msgid.link/20261119-srv6_flavors_endx-v4-0-284cdb484eee@kylinos.cn

Changes in v4:
- Thanks for Andrea' reviewing. All the changes are based on Andrea's suggestion
- Patch 3:
  - always report on every setup error
  - keep adding proxy entry __setup_rt_policy
- Patch 4:
  - update commit subject and description
  - defer proxy route
  - defer setup_hs_lo_addr
- Patch 5:
  - add helper __get_srv6_node_id() and __get_srv6_adjacent_id to get
    node id and adjacent id. Remove __get_srv6_rtcfg_all_id.
  - merge three __get_*_func() to one __get_func() helper
  - update build_csid() to use the 2 new add helper
  - __setup_rt_policy
    - add a check to drop incorrect policy
    - use get_rt_sid() to get the policy
    - read the element once, and pass only what setup_rt_endpoints() needs
  - add a check of the kernel support for End.X PSP.
  - add a own SID for each adjacency
  - add consumed SRH testing for End.X
- Link to v3: https://patch.msgid.link/20261112-srv6_flavors_endx-v3-0-c9177bbbd965@kylinos.cn

Changes in v3:
- Rebase on Andrea's "seg6: fixes for the PSP flavor of SRv6 End"
- Update selftest to support the new SID format
- Link to v2: https://lore.kernel.org/r/20261009-srv6_flavors_endx-v2-0-56ac7f838f41@kylinos.cn

Changes in v2:
- rebase on Andrea's "seg6: ensure packet data is writable before modifying SRH and IPv6 DA"
- Patch 2: Update end_flv8986_core() comment for End.X
- Patch 3: Move ret check in this patch
- Patch 4: Do not remove noflv route
- Link to v1: https://lore.kernel.org/r/20260922-srv6_flavors_endx-v1-0-4d01c05c47b7@kylinos.cn

---
Hangbin Liu (6):
      seg6: split final End process out of flavor processing
      seg6: add RFC8986 flavor support for End.X
      selftests: seg6: move SRv6 End PSP setup into its own helper
      selftests: seg6: explicit cleanup for SRv6 End PSP test
      selftests: seg6: verify PSP flavor on the installed probe route
      selftests: seg6: add PSP flavor testing for SRv6 End.X

 net/ipv6/seg6_local.c                              |  31 +-
 .../testing/selftests/net/srv6_end_flavors_test.sh | 627 +++++++++++++++++----
 2 files changed, 545 insertions(+), 113 deletions(-)
---
base-commit: 0a837a30e55bbea2afb01cf0b3ec0c1d789a73ad
change-id: 20260922-srv6_flavors_endx-9489116d50c4

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

