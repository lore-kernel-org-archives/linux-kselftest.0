Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606769;
	b=DmV08IoKIxTUWp4tGr+2dF/iccse0XBaIldeLFj9SVtATYxEC0FMXNnv/2pDHI9nndNx
	 lJ4j/AfoLSBEl5QoOd6n8uhpd/wfdSYrdnzqGmvqMXdTOe+A5hj/N6ISPOSDIJMfRya2B
	 3ffHJQvMtX3ja/Vwkvbfn+mqCMZXTFmYmZ9xd5XFCu8wrnOUaQaVTn9CTQS4mJC4pje92
	 sFyqBzmApeshdO0r9xA7E7MuK0ZOu2WG9Lf8ix6s/OPgMxCViEmbSsUHTuam2arrv2sou
	 zzDGhPG8djtTx/z0jhNvaPrbFPZPM0zG5F3dUa/sVQamWex3BUxh9hUBFrrz7i9TC8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606769;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=XXgKN/beMqgeQ+PmbCL5ceYo4YIqEjpVx9Qa+4BPJ4o=;
	b=l3i35D2NtTC6omCREGX79yFtAVtPkXeN0fjXsPPVYbKLx3pt08Wl0Sl9xk9EduZt381U
	 nb90l2Hn8StMdaDP5RdTcW/XTyg9K/mv98yBEhHutqXj3q/Bt8vLTHX8/75VzCySoKQsC
	 gA8afA/9lIxcJYEZ17xpOrsYgBQ7ggkdzyv50Mz5IyUifMe+xGNr4GfN15o0TptKuXd5+
	 MYhdSmTaG+mdTTIPjmUum5V7C+j50kDOq7fDk46l5WplutECM9dnlvvZo3yvWkv/O7shs
	 VOaBnT89oOFx69Ai3xfd5E44arA4n6nSS7UjtAQf5leaTVYNG54kKp0QlNw4FBMoljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qJcQPEJg;
	arc=none smtp.remote-ip=91.218.175.151
Received: from mta0.migadu.com (out-151.mta0.migadu.com [91.218.175.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F333606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 01:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F333606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qJcQPEJg
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RcwuQx0QjG4SSZOeSkIB784158cvqk0vaea4kO476SY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796606766; v=1; x=1797211566;
 b=qJcQPEJgGYR4zIIqVVqAGzBQH/eyl7FLthQTulrFIvkgLiTcGn9hOYSSwq0mVL4VYZYIR0Tq
 VbFNncsQicKQvRn8JV1liYZyJ7ixOh037+sZ8BonussT/9UV7UbrYLwkqaNPHKnmZuEnM4vDrux
 vEQ1t6Ifw+fEnzWlTjyLIi8k=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2aec85c14e3a5cd5;
	Mon, 07 Dec 2026 01:26:06 +0000
X-Mizu-Trace-ID: 2aec85c14e3a5cd5
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Mon, 07 Dec 2026 09:25:15 +0800
Subject: [PATCH net-next v7 5/6] selftests: seg6: verify PSP flavor on the
 installed probe route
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
Message-Id: <20261207-srv6_flavors_endx-v7-5-915f36aaaa35@kylinos.cn>
References: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
In-Reply-To: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
To: Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Older kernels (v6.0) can accept an End PSP route while ignoring the
flavor attribute. A successful route add then lets the selftest proceed,
and the PSP tests fail instead of being skipped.

Read back the probe route and check that it reports the requested
flavor before running the tests.

Split the probe into check_kernel_support() so the follow-up End.X
tests can handle probe failure independently. Keep the existing
kselftest skip behavior for End.

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 .../testing/selftests/net/srv6_end_flavors_test.sh | 42 ++++++++++++++++------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/net/srv6_end_flavors_test.sh b/tools/testing/selftests/net/srv6_end_flavors_test.sh
index 03c11a825c32..cd81b921c13c 100755
--- a/tools/testing/selftests/net/srv6_end_flavors_test.sh
+++ b/tools/testing/selftests/net/srv6_end_flavors_test.sh
@@ -1336,16 +1336,19 @@ test_iproute2_supp_or_ksft_skip()
 	fi
 }
 
-test_kernel_supp_or_ksft_skip()
+check_kernel_support()
 {
-	local flavor="$1"
+	local action="$1"
+	local flavor="$2"
 	local test_netns
+	local policy
 
 	test_netns="kflv-$(mktemp -u XXXXXXXX)"
+	policy=(action "${action}" flavors "${flavor}")
 
 	if ! ip netns add "${test_netns}"; then
 		echo "SKIP: Cannot set up netns to test kernel support for flavors"
-		exit "${ksft_skip}"
+		return 1
 	fi
 
 	if ! ip -netns "${test_netns}" link \
@@ -1353,7 +1356,7 @@ test_kernel_supp_or_ksft_skip()
 		echo "SKIP: Cannot set up dummy dev to test kernel support for flavors"
 
 		ip netns del "${test_netns}"
-		exit "${ksft_skip}"
+		return 1
 	fi
 
 	if ! ip -netns "${test_netns}" link \
@@ -1361,19 +1364,38 @@ test_kernel_supp_or_ksft_skip()
 		echo "SKIP: Cannot activate dummy dev to test kernel support for flavors"
 
 		ip netns del "${test_netns}"
-		exit "${ksft_skip}"
+		return 1
 	fi
 
 	if ! ip -netns "${test_netns}" -6 route \
 		add "${IPv6_TESTS_ADDR}" encap seg6local \
-		action End flavors "${flavor}" dev "${DUMMY_DEVNAME}"; then
-		echo "SKIP: ${flavor} flavor not supported in kernel"
+		"${policy[@]}" dev "${DUMMY_DEVNAME}"; then
+		echo "SKIP: ${action} flavor ${flavor} not supported in kernel"
 
 		ip netns del "${test_netns}"
-		exit "${ksft_skip}"
+		return 1
 	fi
 
-	ip netns del "${test_netns}"
+	if ! ip -netns "${test_netns}" -6 route show | grep -q "${flavor}"; then
+		echo "SKIP: ${action} flavor ${flavor} not supported in kernel"
+
+		ip netns del "${test_netns}"
+		return 1
+	fi
+
+	ip netns del "${test_netns}" || true
+}
+
+# Exit with ksft_skip when check_kernel_support() fails, e.g. when
+# the action with the flavor is not supported.
+test_kernel_supp_or_ksft_skip()
+{
+	local action="$1"
+	local flavor="$2"
+
+	if ! check_kernel_support "${action}" "${flavor}"; then
+		exit "${ksft_skip}"
+	fi
 }
 
 # Before enabling the tests with a consumed SRH, make sure that the rules they
@@ -1452,7 +1474,7 @@ test_dummy_dev_or_ksft_skip
 # NEXT-C-SID is not checked: every kernel and iproute2 version that
 # supports PSP also supports NEXT-C-SID.
 test_iproute2_supp_or_ksft_skip psp
-test_kernel_supp_or_ksft_skip psp
+test_kernel_supp_or_ksft_skip End psp
 check_srh_match_support
 
 set -e

-- 
2.56.0

