Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350384;
	b=gA+9n2GiV1zALbT7DDD1L7mqEzI2gzCNKHTQVtzQOILwgkHRwJOXvDN3ec+EVIuA1lck
	 Ne1IEmF3edkhpg1GdQs6mh3eTVj9uwJftxK99XPktI4ulcvCMNck3TTNMsTqG/UOh00iZ
	 3Z4uajhDe4CVm9LidqPsbRQoV3zRWdmYIG7TF1RbPwcQxMbf63rgyR4kr3htfrakGYFxe
	 Tqq3MchQyrbtL2iazmLuWQI7LkQs4J7hBrOw4M+in71O5zFkwoqWISlQQ12/8Ebm2ITW9
	 TkBOk/oGIJMu2a1WqTbjK5LWwnHdTHCLUnNNInvmiZf1fHhiMlnUD6hbjUSCCWLWsGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QuMoTD98TtWM5nXO55Cxuz3Z9UW2+WoIrIJ7F8Nuvc0=;
	b=azYp8qetO4/kgXbO11wDyaQoY0H9epoJH1Vqsq6FgKhm1TQFw0+56CwOWv6umxdYUKa4
	 nseM2U/dXWlI4JeqVTA25xGYKTmvUTZjVsbvCCQy3RW4zAZbO3p93rnc//B2TI/rWfN4k
	 yDfh4l17EjLKy7dc9O+vAqpaTeAGn8i2t0GzwKbfLuZk5G6PJi04vIMBQqVpbPz7PcC8J
	 Grnk68qt+rMaZD9zB0FSBWdrlnxg/6/H4A/V9Oln7tWhbvPTeUl41IP0TFVIIRVQu7Dug
	 HReOBVkkKiIH8mdacR5YvqWj/Mh0u5c0ZdiMsQuFKUnII7sEHB7JAJIPvNXy/J59O7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=KaHH9BgN;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926DE606A321;
	Tue, 15 Dec 2026 15:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926DE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=KaHH9BgN
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUw1-0038U5-Lx; Tue, 15 Dec 2026 16:59:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=QuMoTD98TtWM5nXO55Cxuz3Z9UW2+WoIrIJ7F8Nuvc0=; b=KaHH9BgN2jdg52eBZOmbyma1K1
	NhMbnUshlzRPUIWwT71om0DihxqA9adaCpAutP/8wZ6k+z7A014OFxgTZCc/VWomNhcGlRdDmDuMg
	114oTM11o6sA41bQuewBm1iZw8fbdpIwKsxHXD59Xxme0AGVRlSU+IlDQsf3C447bHepjiJIghdUn
	C04rVWLyIpK70ALjScS+w8V7L7UsWyFnbzUvy2pykr+KtVqvDgzTm29ZrCQZrc6jeEH7MCIjrwa0a
	Xm3aMXuV2TIO8TcvnzePiKgdIoj+rKqll5Cz0yqr2eFdNjZY8PKT44vo8TtaFOseLKT+6FdxSyatH
	scnLkiqw==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUvv-0007pp-8p; Tue, 15 Dec 2026 16:59:19 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUvj-0050Zv-HM;
	Tue, 15 Dec 2026 16:59:07 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Tue, 15 Dec 2026 16:58:49 +0100
Subject: [PATCH net 2/4] selftests/vsock: parametrize
 __test_loopback_two_netns()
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
Message-Id: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
To: Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Run socat with a caller-supplied socket type rather than the default
SOCK_STREAM.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 tools/testing/selftests/vsock/vmtest.sh | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index e92a5a81539a..cc7e34f721b1 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -1114,9 +1114,10 @@ test_ns_diff_local_vm_connect_to_local_host_fails() {
 	return "${KSFT_FAIL}"
 }
 
-__test_loopback_two_netns() {
+__test_loopback_two_netns_sotype() {
 	local ns0=$1
 	local ns1=$2
+	local sotype=$3
 	local port=12345
 	local result
 	local pid
@@ -1126,12 +1127,16 @@ __test_loopback_two_netns() {
 	log_host "Launching socat in ns ${ns1}"
 	outfile=$(mktemp)
 
-	ip netns exec "${ns1}" socat VSOCK-LISTEN:"${port}" STDOUT > "${outfile}" 2>/dev/null &
+	ip netns exec "${ns1}" \
+		socat VSOCK-LISTEN:"${port},socktype=${sotype}" STDOUT \
+		> "${outfile}" 2>/dev/null &
 	pid=$!
 	host_wait_for_listener "${ns1}" "${port}" "vsock"
 
 	log_host "Launching socat in ns ${ns0}"
-	echo TEST | ip netns exec "${ns0}" socat STDIN VSOCK-CONNECT:1:"${port}" 2>/dev/null
+	echo TEST | ip netns exec "${ns0}" \
+		socat STDIN VSOCK-CONNECT:1:"${port},socktype=${sotype}" \
+		2>/dev/null
 	terminate_pids "${pid}"
 
 	result=$(cat "${outfile}")
@@ -1144,6 +1149,16 @@ __test_loopback_two_netns() {
 	return 1
 }
 
+__test_loopback_two_netns() {
+	local -r SOCK_STREAM=1
+	local rc0
+
+	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
+	rc0=$?
+
+	return "$rc0"
+}
+
 test_ns_diff_global_to_local_loopback_local_fails() {
 	init_namespaces
 

-- 
2.56.1

