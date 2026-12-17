Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543336;
	b=oB71R9yiYxtu/9Z6Rht1rCt1CxTvS976PzmDLPiMlRN79X4tTC5YFiqjMyptl+LuxR8B
	 BqMWi0p8/HyqJbnV9UwjCjT2WZl12P6c2D8SaqRbKAo5UW8i/2EXvv+Lu9UgK0nncB25x
	 5+/vg2OmVjQMbl8uHmJ+RjoTG41slSQnr82ni/mFUD7B1zre+bwxegv3kHskZwWHW2qEQ
	 H+5PzJuQQtZFMuwqzxl+kMyJV94ePdOdaOnYInP8cbhHdaOsouU+B/JAicwxvLYi3/Lnk
	 /uoX5d+UmiIN2B6psadNH7LnmQzs1mPgCWX7eroz04NmgV/F2YlmrVQuFZ4tzgxMMRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KPWvIlI+vYWFXiFrvrUDv4ycCFUJmPXPpOE6wip7KrM=;
	b=vsxURGO+2X07Yk0gXUOOEo/NevCrnh7pWAH0BvotueMQvbYJw6Nf9ZC/lS9vPEWCHiSt
	 HNFWBNfsWBOUed8duAHwdJSXe/iP2MtZfgUcXof467eSFAnet18s1lEQHvBthMgoen6EI
	 QtGrLZbNAO0nBZKH1Rnn9kj8xc/Ffh2pz1K6hrwcnepfVTHe8sFBKGw8CrczLflhfohk1
	 iWJyrdyXjQHQCq56HsXWQN6NDJrn6thi8dRgkKnUX7B6EkvUiBM7llBjra94lesMIjF1E
	 mNhIjdxF7vg1O3sghLyUzfmz+Pn2BzDv8OBk7I7h0TDEbbKL5/Je/CKZlEV0LzdwNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HP3vkEWR;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C6C606A337;
	Thu, 17 Dec 2026 21:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C6C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HP3vkEWR
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8H-00AbF0-LJ; Thu, 17 Dec 2026 22:35:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=KPWvIlI+vYWFXiFrvrUDv4ycCFUJmPXPpOE6wip7KrM=; b=HP3vkEWRZwI83XS/Ux0i4Q6BwT
	YjV+WzKwbX8JeUoqEJOs6+EpomViRyB9V1NDMy0IH0w82WnhmCkxuxSANRohlDxQblEc5GVNnDlR9
	fSz39Xhk+iida41hloegXZZunBGI8fYJGfAKYWaSQ+0mGDdWVDpCvzrP7bfKQAOCuCidfzEy+FUP2
	v0PE0Sh0StnboPVHuLY+4Pu8DPDBFJlygN+NRYMbqdwi0V8N10L+r8fgScY5BJj8tMP5i6X8vbblg
	dObrxYCn+2v2W5vsDtPocttvj7pcSZgxxEef17pKJhXincx8BFOzN/CUlKdRI+UTaFXI3Kub8drS2
	B/eWQlfA==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8C-0001l5-69; Thu, 17 Dec 2026 22:35:20 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ7x-00EENI-Ns;
	Thu, 17 Dec 2026 22:35:05 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 17 Dec 2026 22:33:46 +0100
Subject: [PATCH net v2 2/5] selftests/vsock: make terminate_pids()
 synchronous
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
Message-Id: <20261217-vsock-ns-loopback-seqpack-v2-2-27b740ab40e6@rbox.co>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
To: Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Cleanup kill()s socat and returns immediately, without reaping it. Between
the signal and the actual exit, socat may still hold some shared resources
(e.g. port number), so the next iteration can fail. Fix that theoretical
flakiness: wait for the process to exit.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
Note: one unusual user of terminate_pids() is `vm_ssh ...` cleanup in
check_ns_delete_doesnt_break_connection(). Should it be handled solely by
terminate_pidfiles()?
---
 tools/testing/selftests/vsock/vmtest.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index e92a5a81539a..48440ca32e9e 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -461,6 +461,10 @@ terminate_pids() {
 	for pid in "$@"; do
 		kill -SIGTERM "${pid}" &>/dev/null || :
 	done
+
+	for pid in "$@"; do
+		wait "${pid}" &>/dev/null || :
+	done
 }
 
 vng_dry_run() {

-- 
2.56.1

