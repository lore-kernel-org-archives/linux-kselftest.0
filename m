Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661491;
	b=jzYTS7JlKchE1bfzI4veAbBm7rtkh9HFQRvdfbXYfQn4R+6Ynt75BSePlmrqW9xOa0Rm
	 hRVMhGrvl9MMGiHV2/kZUDumVfKSEkx7Aeb9iiCdJf9TPu4/zmM1E1nKC0NCIL1eJZHHB
	 YF4EoUsPOEUG1yHJX4ElexfrQQNd05vzqzIB4kpD7u39ONiPSiCOcNHFtVHgjzwVjitcf
	 8tHx8b5DpUzFFxIyfnAGWp1XSzGVnzfDjoOCM2eJ4VPHhbP8QpL2vTb+2IxV3udHEjAFo
	 gtBcGzaGCVezhiFdDVtywMqM/PnB92e2kwJHWhYkEqhEFqCdULsQEVx84PibgZQxkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661491;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=3SztWcOtzOifoi2GOnkjKWwJsNvj7zDbVcooUvMYMFA=;
	b=P/bs7hVkNybxrPzab0+kSl/BlMYbDtgVuJ7/ub8wi0bEUcD/5W13XBfE8aqTtA4pwe97
	 u9nmkCuFckape4GyhcYJq/QGcGLU6ORWYSRTiILIp9k+YoynafnAfkFuiI9RylDYDaf+f
	 8Q3tkr+OOPQY0CJasVrxvpUV20FTRgGeTUvi4cwkME6+4vu2sxt12g26qt8D/F7eeyzY8
	 HstolWAfPu3h3aIwjC39ruXBLQYzqlIWvwk7fONNwlzGSjRQtH1l3rj6DBFs+B3mQvFGg
	 N1sO8ssJcItJAkVRqzK6Qk2sj0loWevrfu1bf7po9uHdsqxtRuB3DEhezFCE1iTnKgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=lQEEe8MK;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202D7606A31F;
	Wed, 30 Dec 2026 20:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=lQEEe8MK
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 21C43E33F9;
	Wed, 30 Dec 2026 20:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798661479;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=3SztWcOtzOifoi2GOnkjKWwJsNvj7zDbVcooUvMYMFA=;
	b=lQEEe8MKulN02Okw2nSXnuHJs3GWe5LsoYuXBMtVbv8KAnPpfDxOumdRAHL11ZHKz00865
	5TauB9TnwXQ2PJNyDcSGX500Z1fA9B01rsHBAOpVcD4KRULdS5EtqRL+E7CgaZedCg+men
	CedI3VIJ39doYIOWWVrJWASQxQfniFM1uUmQ8IjsQ/aaA6TK7JxFYoxhUrmRrF5LTSrC3+
	ddc9t/9Enm9PSqZm3Lt1I5+rv8wIq3YX6r4u4wkog1/yql0zFbIH8gaOq3gFkQhdAmEggh
	O9fbGyZzYWcvyPINMnXD+2JNqqxiDdawxHJgsToFUDlSgvHMy6NL1xmgMJLMXQ==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Subject: [PATCH 0/6] selftests/net: A few LLM fixes for sporadic issues
Date: Wed, 30 Dec 2026 17:11:07 -0300
Message-Id: <20261230-selftests-net-sporadic_fixes-v1-0-9ab985826116@marliere.net>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFtlNWsC/yXM0Q6CMAyF4VchvXYRBkr0VYgxZRykRgdZpzEhv
 LubXv7tybeSIgiUzsVKAW9RmX2KaleQm9jfYGRITba0x8rWpVE8xgiNajyi0WUOPIi7jvKBmgb
 ccns61A0sJWIJ+D2S0F3+ra/+DhezmRc9K0wf2Lspn5K5f7J42rYvCozweZsAAAA=
X-Change-ID: 20261230-selftests-net-sporadic_fixes-4ea7a79534e2
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798661473; l=1474;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=xoec5iKLPn+wKftfmHs+YlNwU+7CDNZljhpRmfag6i8=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QKRVpmE4WRiaQfQIG8AOcFc6r5rNiFsPsA4hspPKzQMCcsvZ6a7JIEd+43Extk8Hp+0M9XGcvsF
 Nd1+qu4JYkQU=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

This series was prepared with LLMs, but with extensive testing. The issues
were found through openSUSE and SUSE CI. For now we ignore the issues but
the tests have room for improvement. Please consider merging, thank you!

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
Ricardo B. Marlière (SUSE) (6):
      selftests: forwarding: [ip6]gre_custom_multipath_hash: Use more flows
      selftests: forwarding: bridge_locked_port: Flush neighbours in MAB test
      selftests: forwarding: dual_vxlan_bridge: Disable IPv6 autogen on w2
      selftests: net: gre_gso: Wait for IPv6 DAD
      selftests: net: icmp: Wait for IPv6 neighbour resolution
      selftests: net: fib_tests: Wait for the mangle test server

 tools/testing/selftests/net/fib_tests.sh           |  6 ++--
 .../selftests/net/forwarding/bridge_locked_port.sh |  5 +++
 .../selftests/net/forwarding/dual_vxlan_bridge.sh  |  1 +
 .../net/forwarding/gre_custom_multipath_hash.sh    | 40 +++++++++++++---------
 .../net/forwarding/ip6gre_custom_multipath_hash.sh | 40 +++++++++++++---------
 tools/testing/selftests/net/gre_gso.sh             | 10 +++++-
 tools/testing/selftests/net/icmp.sh                |  8 +++++
 7 files changed, 73 insertions(+), 37 deletions(-)
---
base-commit: 14fad56fae1997855d9dc227ba62e4c2a6b36416
change-id: 20261230-selftests-net-sporadic_fixes-4ea7a79534e2

Best regards,
--  
Ricardo B. Marlière (SUSE) <ricardo@marliere.net>

