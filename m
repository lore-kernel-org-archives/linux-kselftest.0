Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179589;
	b=1Mv22/9Z+7EDjaIQmBalXv6ru/PT/aQczYPTbbVq4et10ajy88yg6inzGPRqfQRUzSD3
	 OiZmp1YAf5/xiPBmcNhhbCq468fq2wWn66+RFG8uCvjkwlAOSTaQUK61+ngb7fsQa7JdL
	 kgSnkie0+1c+J+z68XVS1C+tqBuDpRzdhSkR02OXnuy2jU3OE6kk/vnPvBNEQqVP7SgAK
	 a9EGdRSTo0CE+Kbv+gQRM/A+1t3Gm2uinVeCJgRu9qBTDSK/0i09CwU+KGALrPqJFQMez
	 kyBNzFHCio0OFuSczZXaUPbjyvhDk0hgGkfkHjSq1umP72wy3iQQDvPcBsGRv877CVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179589;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=CuxvJVst2NfCbQC3LzlhgaH0J3yS7v0nv2NvsCR96ew=;
	b=Yw/ftqBzxlZ5yFxpkL9bkwealpdk0cdIxpKRTh3MCHCOXFZeq6APKjG6pYt715a28Gik
	 M3AZycQ401A74Knis3BJuQJFPvvf0DAu1Z1nFeuqLVK9nMbkyN/CXH8ULiXtWW66+6cFx
	 IzxcBWHQcmyW7PrZYV6WobMkrsXXhgQb3/GkAi+rW3MFWS26UolsRRAwitBDi0kqcX+hB
	 d/9SisSmfboXMvg8YM1EVmju6Kcu4qsl8inWT1jHPIG/F4WX1xiPAuPDeZlHB0yPxTVTM
	 uDlrH3smzcLnu59ygYtkVHzjKMI4uAaHF3Xut1h/QtrLMH4A93enDigEuhXEreLdj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=VfcMgZLl;
	arc=none smtp.remote-ip=173.37.142.91
Received: from alln-iport-4.cisco.com (alln-iport-4.cisco.com [173.37.142.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C81606A687;
	Sun, 13 Dec 2026 16:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C81606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=VfcMgZLl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5300; q=dns/txt;
  s=iport01; t=1797179588; x=1798389188;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=CuxvJVst2NfCbQC3LzlhgaH0J3yS7v0nv2NvsCR96ew=;
  b=VfcMgZLlMnW5PfjpFSDM8RGrRsuk+CpyPR/i6zkbghkY3Kt6UoaC7nYL
   eE3nCchfNdDwHYgJ+M0uD1rvJFSI6nRh4lAJwwF9OG3lqauCObDg4sgEY
   ydsj8tig/QVhUv4umR4+hxWFLyI2CPn/o3MxDtTH5kp0Hd6XGzRUOzOEs
   rzSEpjZa9KgXZ8uFh481cGLwJ2uuL6xUcCksHRxwxU8n5itqhGM8s65V3
   viaMYX/r6pVRc6UfSwToKfDhPm4Jxa8gMAUj45lpcBNI/indeqSsy0q/4
   thAgiDHx7FN/Dj+tECK6fTcoG6/q1GWOAJjhLcAZzX4lpbccAGjTgoAY4
   w==;
X-CSE-ConnectionGUID: csXDCYHLQaKQ0sNbxOf1NQ==
X-CSE-MsgGUID: jwYnXZO2QzCsRNZJthrDCw==
X-IPAS-Result: =?us-ascii?q?A0AnAABHyB5r/5UQJK1aHQEBAQEJARIBBQUBgXwIAQsBg?=
 =?us-ascii?q?laBVUNJhFmIG4c4giGeLIF+DwEBAQ9RBAEBhQUCjiQCJjQJDgECBAMCAwEBA?=
 =?us-ascii?q?QEBAQEBAQEBAQoBAQUBAQECAQcFgQ4ThlyQEwIBAyMECwFGECUCJgICRQEQB?=
 =?us-ascii?q?gESgwKCdQO4c3p/M4EBhH7ZS4FoAQsUAYEKLgGFc4JuAYFyhAo7hEQnG4FJR?=
 =?us-ascii?q?IEVg2qBBQGDGYQAgmoEgxwSmkgJP4ECHANZLAFVEw0KCwcFY1IzAyAKCxISG?=
 =?us-ascii?q?BUCFB0SDwQWMh1wDCcSKRcvWBsGBYEccxQEE4ESgQNbgSsmXQEhgQZOgSgCB?=
 =?us-ascii?q?oJKggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcIAxoFQAIfC?=
 =?us-ascii?q?AINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdtBxcnAhgNSBEsF?=
 =?us-ascii?q?CMGDxkEPQFuB5VIgi0CXxJ7CQslWi0BGGgwll5JjkihEYQtgWmgEjOXapMJm?=
 =?us-ascii?q?Qgjo20DTYRrgWg8gVkzGggbFYMiUxkPji4LC5MdAb8dJzI9AgcCBw4DC5F5g?=
 =?us-ascii?q?W8BAQ?=
IronPort-Data: A9a23:UL2P8KKW5W6Vb5djFE+RepQlxSXFcZb7ZxGr2PjKsXjdYENShTxTy
 mFMWmCPPKuDYmOmetsjOou3oE4AucXQzIU1HgUd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWcvajh8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1lF3EaFrw43t9+IlgW7
 toSOBcDNza60rfeLLKTEoGAh+wqKM3teYdasXZ6wHSAV7AtQIvIROPB4towMDUY358VW62AI
 ZNHL2MzPXwsYDUXUrsTIIk3gOazhnr/WzZZs1mS46Ew5gA/ySQgiue3b4KMKoHiqcN9nFmpo
 FL02D7AEDoBDvqt6yaF6F6Hmbqa9c/8cMdIfFGizdZmiUOew0QfAQMbUF+8r+X/jEOiM/pEJ
 0I89C0rrKMy+VLtS9SVdwK5pHqJuxQ0VN1XHOk3rgqKz8L87gqEA2EWQyJpa9E8ssIyAzsw2
 Tehn9TzACdHs7CPT3+ZsLCOoluaOjUfJEcBaDUCQA9D5MPsyKkojg/GTv5gHbSzg9mzHiv/q
 xiDqiQkiqpQi8MX26il1VTahTTqrZihZhY87AjRX0q/4w95bZLjbIutgXDf7PBdPMOaQ0OHs
 XwshceT9qYNAIuLmSjLR/8CdJmt5vCYIHjfmlNrEYUs7CiF5XGuZ8ZT7St4KUMvNdwLERfvb
 VPftB15+pBeJj2pYLVxbob3DN4lpZUMDvzsUvTSK94LaZ9reUrepmdlZFWb2Cbml01EfbwDB
 Kp3uP2EVR4yYZmLBhLtLwvB+dfHHhwD+F4=
IronPort-HdrOrdr: A9a23:GQGa36qr3r50vdp4yWvR33UaV5rdeYIsimQD101hICG9vPbo8/
 xG+8576faUslgssR4b9OxoVJPrfZqYz+8W3WBzB9iftXfd2FdARbsKheDfKn/bak7DH4VmuZ
 uIHZIObeHYPBxWgdn35Q+gH81l4tWWmZrY/Nv2/jNBQR5nbqd44xw8MAaUFUVqWBJLbKBJcq
 Z0nvA3wAaISDAwctmxAGUDUqzoot3Gk4+jXDs9biRXkDVnSViTmcTH+9/y5GZkbw9y
X-Talos-CUID: =?us-ascii?q?9a23=3AOZuKNmhjo+QVyPTSNrQ8nd7J+jJueWbt4FzhA2u?=
 =?us-ascii?q?BAEVQEKazQ0+39vpCqp87?=
X-Talos-MUID: 9a23:xIwXfQVwdqQxlALq/D3ztTdSBuAy2raFE3oro7cau9OoHjMlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="927270185"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:48 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 4C42518000156;
	Sun, 13 Dec 2026 16:32:47 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:26 -0800
Subject: [PATCH net-next v7 04/10] enic: serialize V2 VF mailbox requests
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
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-4-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Stanislav Fomichev <sdf@fomichev.me>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=5435;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=jOVlrkTZ10Sc1mJFFsn4ThJipEmbGzb2Wtf3gpSrON8=;
 b=sOp7cXzi9wvVj8JKamTKmNmlfV6lo2KWP52rLTjIwMEq9cSWT8bUtVXzh3Rcywwqxo4yTkOf8
 FA+YiB4xEfDCxj7R4EKBArUGRjcCwjq5GBjGBX+z9//IzLjUZIBlSNR
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

The VF has one expected-reply slot and one completion. Prepare for the
additional VF configuration requests introduced later in this series
by serializing the request lifetime with a VF-only mutex.

Hold the mutex from before the reply slot is armed until the caller
consumes the reply, timeout or send error. Recheck registration after
taking the mutex. The sender already clears an armed reply on send
failure. Unsolicited PF notifications and acknowledgments retain their
separate paths.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h      |  8 ++---
 drivers/net/ethernet/cisco/enic/enic_mbox.c | 49 +++++++++++++++++++++++++++--
 2 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index 77c805686450..f0bfc9c3aaeb 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -340,12 +340,12 @@ struct enic {
 	/* MBOX protocol state — mbox_lock serializes admin WQ sends */
 	struct mutex mbox_lock;
 	u64 mbox_msg_num;
-	/* MBOX request-reply state.  Existing request callers allow only one
-	 * request in flight.  The state lock arbitrates reply acceptance against
-	 * timeout invalidation, while mbox_comp publishes the accepted result to
-	 * the requester.
+	/* The VF request mutex serializes ownership of the reply slot.
+	 * The state lock arbitrates reply acceptance against timeout, and
+	 * mbox_comp publishes the accepted result to the requester.
 	 */
 	struct completion mbox_comp;
+	struct mutex vf_mbox_request_lock; /* serializes VF request lifetimes */
 	spinlock_t mbox_state_lock;	/* protects expected reply state */
 	u64 mbox_expected_msg_num;
 	u8 mbox_expected_reply;
diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.c b/drivers/net/ethernet/cisco/enic/enic_mbox.c
index a1f8138d0bbd..d1b6f13c8002 100644
--- a/drivers/net/ethernet/cisco/enic/enic_mbox.c
+++ b/drivers/net/ethernet/cisco/enic/enic_mbox.c
@@ -226,6 +226,32 @@ static int enic_mbox_wait_reply(struct enic *enic, unsigned long timeout_ms)
 	return err;
 }
 
+static void enic_mbox_vf_request_start(struct enic *enic)
+{
+	mutex_lock(&enic->vf_mbox_request_lock);
+	reinit_completion(&enic->mbox_comp);
+	spin_lock_bh(&enic->mbox_state_lock);
+	enic->mbox_expected_msg_num = 0;
+	enic->mbox_expected_reply = 0;
+	spin_unlock_bh(&enic->mbox_state_lock);
+}
+
+static void enic_mbox_vf_request_abort(struct enic *enic)
+{
+	lockdep_assert_held(&enic->vf_mbox_request_lock);
+	spin_lock_bh(&enic->mbox_state_lock);
+	enic->mbox_expected_reply = 0;
+	enic->mbox_expected_msg_num = 0;
+	spin_unlock_bh(&enic->mbox_state_lock);
+	mutex_unlock(&enic->vf_mbox_request_lock);
+}
+
+static void enic_mbox_vf_request_finish(struct enic *enic)
+{
+	lockdep_assert_held(&enic->vf_mbox_request_lock);
+	mutex_unlock(&enic->vf_mbox_request_lock);
+}
+
 int enic_mbox_send_link_state(struct enic *enic, u16 vf_id, u32 link_state)
 {
 	struct enic_mbox_pf_link_state_notif_msg notif = {};
@@ -631,6 +657,7 @@ int enic_mbox_vf_capability_check(struct enic *enic)
 	u32 version;
 	int err;
 
+	enic_mbox_vf_request_start(enic);
 	WRITE_ONCE(enic->pf_cap_version, 0);
 	req.version = cpu_to_le32(ENIC_MBOX_CAP_VERSION_1);
 
@@ -638,11 +665,14 @@ int enic_mbox_vf_capability_check(struct enic *enic)
 					ENIC_MBOX_VF_CAPABILITY_REQUEST,
 					ENIC_MBOX_VF_CAPABILITY_REPLY,
 					&req, sizeof(req));
-	if (err)
+	if (err) {
+		enic_mbox_vf_request_abort(enic);
 		return err;
+	}
 
 	err = enic_mbox_wait_reply(enic, 3000);
 	version = READ_ONCE(enic->pf_cap_version);
+	enic_mbox_vf_request_finish(enic);
 	if (err) {
 		netdev_warn(enic->netdev,
 			    "MBOX: no capability reply from PF\n");
@@ -664,15 +694,19 @@ int enic_mbox_vf_register(struct enic *enic)
 	bool registered;
 	int err;
 
+	enic_mbox_vf_request_start(enic);
 	WRITE_ONCE(enic->vf_registered, false);
 
 	err = enic_mbox_vf_send_request(enic, ENIC_MBOX_VF_REGISTER_REQUEST,
 					ENIC_MBOX_VF_REGISTER_REPLY, NULL, 0);
-	if (err)
+	if (err) {
+		enic_mbox_vf_request_abort(enic);
 		return err;
+	}
 
 	err = enic_mbox_wait_reply(enic, 3000);
 	registered = READ_ONCE(enic->vf_registered);
+	enic_mbox_vf_request_finish(enic);
 	if (err) {
 		netdev_warn(enic->netdev,
 			    "MBOX: VF registration with PF timed out\n");
@@ -692,16 +726,24 @@ int enic_mbox_vf_unregister(struct enic *enic)
 
 	if (!READ_ONCE(enic->vf_registered))
 		return 0;
+	enic_mbox_vf_request_start(enic);
+	if (!READ_ONCE(enic->vf_registered)) {
+		enic_mbox_vf_request_finish(enic);
+		return 0;
+	}
 
 	err = enic_mbox_vf_send_request(enic,
 					ENIC_MBOX_VF_UNREGISTER_REQUEST,
 					ENIC_MBOX_VF_UNREGISTER_REPLY,
 					NULL, 0);
-	if (err)
+	if (err) {
+		enic_mbox_vf_request_abort(enic);
 		return err;
+	}
 
 	err = enic_mbox_wait_reply(enic, 3000);
 	registered = READ_ONCE(enic->vf_registered);
+	enic_mbox_vf_request_finish(enic);
 	if (err)
 		return err;
 	if (registered)
@@ -719,6 +761,7 @@ void enic_mbox_init(struct enic *enic)
 	 */
 	if (!reinit) {
 		mutex_init(&enic->mbox_lock);
+		mutex_init(&enic->vf_mbox_request_lock);
 		init_completion(&enic->mbox_comp);
 		spin_lock_init(&enic->mbox_state_lock);
 		enic->mbox_msg_num = 0;

-- 
2.43.0

