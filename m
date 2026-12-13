Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179573;
	b=JLTJ88ubgdDK9QZQ5QlET4JrUzP15nhwcuSoATAgkAtEJINMWKhF2xc+YtqnXiACjdL5
	 iLXm6nY/8WFVwo9XtAQ07otN7HIeb85bLauXNZQFp4g7QE5A1f95JcXWRuCzgGMxlf3Zf
	 JCPnjtxbioQjAVdsu94DMfVqZl/aGRwi5myluVxl2r8tpIskACs1JE3J9FpBZLY9hholN
	 KxHL3iETYCDID7ml2fgVO3mF1Pd6sBHNuHNE/rcb2X8VWtGUDaidR3Brl2Ygy2gdViRFv
	 VtBWlY2XlrvIYB6cRqJ2Ukd7wPROG4RvoYMWbZH7w38lV8tLUce+1LHoQG6f06oHeIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179573;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=SBA7w+ZgNMEdaeaERyRjIZ/btdq2+cHDMw1Lqk5rhQY=;
	b=QWqnn2MPiKZ1+KFvaLunwzScgQnEB2Emavg+FW5GCQVYKAAeS1if1zJpEvhuo+ERWipU
	 dkOdepun1uHaplv5lWMKBhZXIbqgGEf4+gtJZWxonHUpBKfPaxKz52t/5FXEKaNBSCDbA
	 Bnv9hzJVfERkKlQI3wyCWt+57fsydYCEcWHM2mq+DH6AzU92EV1wrEiBtTScw6PZF26lH
	 Btxgvwdmc3+t6HXebrP/nzbikgyBn9mBUnvrRD74Q5txjtPNc0TL+JEL6/vRgSZh0v+AK
	 GnpFiSubux8R37syV3ohUZb5HPzIkqqLITRBQamLgUQuUQkwiOEy9ifemLsyVhKxfeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=dWPW2PBF;
	arc=none smtp.remote-ip=173.37.142.89
Received: from alln-iport-2.cisco.com (alln-iport-2.cisco.com [173.37.142.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A04606A339;
	Sun, 13 Dec 2026 16:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A04606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=dWPW2PBF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=42625; q=dns/txt;
  s=iport01; t=1797179572; x=1798389172;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=SBA7w+ZgNMEdaeaERyRjIZ/btdq2+cHDMw1Lqk5rhQY=;
  b=dWPW2PBFpKg0Hxv6OaQwnJhML4mv7/aHsdTvUsFrmI8xHVLYO/5IhPSP
   hJS2mfj3qWXTAIYwcnvjS2pevijLnvvN2Lo1V5/1VgBVdwLPBxH5prI98
   IUifHc6riX/+AQRMwuW7BcfaxCouUjd2TshrceDUY6G9GK+xnEKctGpMI
   bUt9HOdzTysPrLOCZrmEO3SdwPqmjq3r04w1upDDUcysjxnuXY1skzwmC
   4Cd9V3rJYtGIwBMOZIuMxk9/ooYoLWC6KudOyu4i4nneBGerZiGuFprye
   quG6iACCUcgbvOpwAeK9XbsDZWmcK9ULYf5hOUCwwSkafTTLpRMBwXpdS
   A==;
X-CSE-ConnectionGUID: w9qJloOYTsiMfSCdAtWnRg==
X-CSE-MsgGUID: qDiZiTgbSoCP0XqikzXVhw==
X-IPAS-Result: =?us-ascii?q?A0AaAADzxR5r/5UQJK1QChwBAQEBAQEHAQESAQEEBAEBg?=
 =?us-ascii?q?XwHAQELAYIXP3VgQ0mEWYgbhziCIZFTjFkUgWoPAQEBD0QNBAEBghKCcwKOJ?=
 =?us-ascii?q?AImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBBwWBDhOGTw2QEwIBA?=
 =?us-ascii?q?xoBCARAEhAlAiYCAkYQBgESgipYAYJ0AxEGuFR6fzOBAYR+2UuBaAEFBhQBg?=
 =?us-ascii?q?QouAYVzgm4BgXKECjuDSXsnG4FJRIEVglmBEWsaAYMQCQuDdYJqBIINgQ8Sg?=
 =?us-ascii?q?VKBBIIegxaSPgk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUHRIPBBYyH?=
 =?us-ascii?q?XAMJxIpFy9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBk6BKAIGgkqCAAIBRkEOB?=
 =?us-ascii?q?0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IAg0McjkQMBwkL?=
 =?us-ascii?q?wUXJjwbB4EMJx0bFw4CKAYVIQuBCxoFB20HFycCGA1IESwUIwYPGQQ9AW4Hl?=
 =?us-ascii?q?UiCKAYBUQ4SAQYHCBcQGwEiCQsHDAgKBiAmCgQtAQMMCSkKGxUFAg8fAQgTE?=
 =?us-ascii?q?BmSYwkBgyxJjV1rgTWfXIQtgWmKPZVVM5dqkwmZCCONaJVAJwYPCQECTYRrg?=
 =?us-ascii?q?Wg8gVkzGggbFTuCZxNAGQ+OKwMLC4hziioBvx0nMgIBATsHAgcPApFzBA0Xg?=
 =?us-ascii?q?VgBAQ?=
IronPort-Data: A9a23:aAXX0K/kAcfmyCnKaAobDrUDK3+TJUtcMsCJ2f8bNWPcYEJGY0x3n
 zRLWGCAOfqJZjenf9siPIjk809UupbXy95jTldlrX1EQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDtPs/jrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kpbJQ6/uFQMF1V9
 NkWExsBRwy8gdi5lefTpulE3qzPLeHiOIcZ/3UlxjbDALN/G9bIQr7B4plT2zJYasJmRKmFI
 ZFHL2MxKk2cMnWjOX9PYH46tPyhmnjkcz5YgFmUvqEwpWPUyWSd1ZC8aoaOJYDTG5o9ckCwv
 07HzWXFDRshM/enkQqc83G+ttHPgnauMG4VPPjinhJwu3Wfz3IeDTUaXEW2pP2+hFL4Xd9DQ
 2QP9iQGo6839UerQ8e7WhDQiGGFuhoRXtB4HOo95wWAjKHT5m6xC2QZSzdTZcAOt8IsQzEuk
 FiTkLvBBTt1taa9Sn+H8LqQ6zSoNkA9LnIIbAcHQBED7t2lp5s85jrUTstqEIa2g8fzFDW2x
 CqFxAA3gbkJgNFI0ain8V3ZqzaxoJ6PRQ5dzh3eVG+j7ytjaYKlbpDu4l/ehd5ELYCEXhyCs
 WIClsy28u8DF9eOmTaLTeFLG6umj96BMTvBkRtsBJQl+Sig4GKLY49d+nd9KV1vP8JCfiXmC
 GfVtB9d6YF7InSnd+l0bpi3BsBsyrLvfekJTdjdat5IJ5w0fwid8WQ3Pwib3nvmlw4nlqRX1
 YqnTPtAxE0yUcxPpAdajc9HuVP37kjSHV/ueK0=
IronPort-HdrOrdr: A9a23:w6/+JaAcAYCxikPlHela55DYdb4zR+YMi2TDGXoBLSC9Ffb4qy
 nOppomPHDP5Qr5NEtLpTnEAtjjfZq+z/FICPcqXYtKNTOO0ACVxcNZnOjfKlbbdxEWmNQtsJ
 tIQuxSBML9CF5igd2/wgWpeuxQueWvweSEifjTynF1QRovUaFv6A9lFh2We3cGIjWufaBJc6
 a0145guyeqf2gRY4CQA3kIWPWGmvjw/aiWGSLvw3UcmXOzZfTC0s+ALySl
X-Talos-CUID: =?us-ascii?q?9a23=3AyXrwc2pjPMUWTxGaP0bEK+bmUd90a1/Zy1DhH1S?=
 =?us-ascii?q?5LGhSY7G8VWCWwqwxxg=3D=3D?=
X-Talos-MUID: 9a23:Dx5EvQn1kfZsyLmJ90uIdnp7GMZa4pihAnsKuq1ei9CFNj5ABTeC2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="924374167"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:50 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 0208F18000156;
	Sun, 13 Dec 2026 16:32:48 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:27 -0800
Subject: [PATCH net-next v7 05/10] enic: recover V2 VF mailbox after
 request failure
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
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-5-242d103cf9dc@cisco.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=44197;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=h9YqEulYM00f2hkoP0NxLHDWMU7x8JeqANbVWg9FvRI=;
 b=xk+z2V8hFqyEbRSd4UesZeYKkegeFYqkasgNIzhhNJfZlkYf2Ka80JbPDWiU5U2VtQ01wknsv
 hJ0ORdVNY6YD7sZXv3HbY0ER+/ryo6UP9ANGN3JDqoCybVBaE4BR1DK
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

A mailbox send can complete and still lose its reply. The VF then cannot
know whether the PF changed its state. If send completion itself times
out, the admin WQ descriptor may still belong to the device.

Reconnect after a lost or inconsistent reply. On a send completion
timeout, retain the mapping on the admin WQ, block sends and start
recovery after releasing the sender lock. The admin channel can reopen
only after close reaches DOWN. A QP_DISABLE error can be returned after
both admin queues stop and the old resources are released. Keep a channel
with unresolved DMA quarantined for the final remove-time recheck.

Use a separate VF mailbox work item to share the watchdog's hang reset
sequence without losing an independent watchdog event. The VF uses the
native HANG_RESET and HANG_RESET_STATUS commands directly. Skip
HANG_NOTIFY for mailbox recovery since the fault is not a Tx hang. Use
INIT after direct SOFT_RESET only for a V2 VF. That path needs a PF which
permits the reset, status and INIT commands.

Arm RX quarantine before replacing the VF admin channel and clear it
only after VF registration and the final mailbox state check succeed.
Discard the old PF registration and link state when replacing the
channel. If mailbox state changes after CMD_ENABLE, mask and synchronize
the datapath IRQs and clear its completion state only after every data
queue stops. Defer PF notification ACKs off receive dispatch and check
the PF's source against the completion metadata.

If a second mailbox fault interrupts datapath reopen after successful VF
registration, the VF can remain administratively up with carrier off.
An administrative down/up retries registration and datapath open when
the VF is present and the PF responds. Bound the recovery follow-up so
repeated registration failures do not cause a reset loop.

Sashiko identified the shared reset scope and redundant reopen checks.
Codex assisted with the split, code review and changelog.

Link: https://lore.kernel.org/r/179648809418.3146.9244959051160965661@kernel.org
Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h       |  26 ++
 drivers/net/ethernet/cisco/enic/enic_admin.c |  37 ++-
 drivers/net/ethernet/cisco/enic/enic_main.c  | 436 ++++++++++++++++++++++-----
 drivers/net/ethernet/cisco/enic/enic_mbox.c  | 184 ++++++++++-
 drivers/net/ethernet/cisco/enic/enic_mbox.h  |   2 +
 drivers/net/ethernet/cisco/enic/enic_rq.c    |  11 +-
 6 files changed, 597 insertions(+), 99 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index f0bfc9c3aaeb..7fddd68e3213 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -254,6 +254,7 @@ struct enic {
 	struct timer_list notify_timer;
 	struct work_struct reset;
 	struct work_struct tx_hang_reset;
+	struct work_struct vf_mbox_recovery_work;
 	struct work_struct change_mtu_work;
 	struct msix_entry *msix_entry;
 	struct enic_msix_entry *msix;
@@ -314,6 +315,27 @@ struct enic {
 	enum enic_admin_chan_state admin_chan_state;
 	/* Blocks sends throughout close, partial open and timeout recovery. */
 	bool mbox_send_disabled;
+	/* A send timeout leaves WQ descriptor ownership unresolved until channel
+	 * shutdown proves that both admin queues stopped.
+	 */
+	bool mbox_tx_poisoned;
+	/* After a lost or inconsistent reply, the VF cannot know whether the PF
+	 * applied the request. Reconnect during the next open or reset.
+	 */
+	bool vf_mbox_reconnect_required;
+	/* Prevent a mailbox fault from scheduling another worker during
+	 * recovery. A failed recovery remains quarantined until a later
+	 * external recovery event or close/open.
+	 */
+	bool vf_mbox_recovery_active;
+	/* Detect a new fault during VF re-registration before clearing the
+	 * reconnect-required state.
+	 */
+	u32 vf_mbox_fault_generation;
+	/* One slow-path-owned predicate keeps the RX hot path fail-closed while
+	 * VF registration is lost or receive state may not match the PF.
+	 */
+	bool vf_rx_quarantined;
 	/* RTNL protects software open/stop pairing; this does not prove DMA stop. */
 	bool datapath_open;
 	struct vnic_wq admin_wq;
@@ -347,6 +369,10 @@ struct enic {
 	struct completion mbox_comp;
 	struct mutex vf_mbox_request_lock; /* serializes VF request lifetimes */
 	spinlock_t mbox_state_lock;	/* protects expected reply state */
+	spinlock_t vf_ack_lock;		/* protects vf_ack_list */
+	struct list_head vf_ack_list;
+	struct work_struct vf_ack_work;
+	unsigned int vf_ack_count;
 	u64 mbox_expected_msg_num;
 	u8 mbox_expected_reply;
 	bool mbox_initialized;
diff --git a/drivers/net/ethernet/cisco/enic/enic_admin.c b/drivers/net/ethernet/cisco/enic/enic_admin.c
index d4f3f58a0ec2..8b36dadb6463 100644
--- a/drivers/net/ethernet/cisco/enic/enic_admin.c
+++ b/drivers/net/ethernet/cisco/enic/enic_admin.c
@@ -134,14 +134,22 @@ unsigned int enic_admin_wq_cq_service(struct enic *enic)
  */
 #define ENIC_ADMIN_MSG_MAX	256
 
+static void enic_admin_rx_lost(struct enic *enic)
+{
+	if (enic_is_sriov_vf_v2(enic))
+		enic_mbox_vf_require_reconnect(enic);
+}
+
 static void enic_admin_msg_enqueue(struct enic *enic, void *buf,
 				   unsigned int len)
 {
 	struct enic_admin_msg *msg;
 
 	msg = kmalloc_flex(*msg, data, len);
-	if (!msg)
+	if (!msg) {
+		enic_admin_rx_lost(enic);
 		return;
+	}
 
 	msg->len = len;
 	memcpy(msg->data, buf, len);
@@ -154,6 +162,7 @@ static void enic_admin_msg_enqueue(struct enic *enic, void *buf,
 			netdev_warn(enic->netdev,
 				    "admin msg backlog full (%u); dropping\n",
 				    ENIC_ADMIN_MSG_MAX);
+		enic_admin_rx_lost(enic);
 		return;
 	}
 	list_add_tail(&msg->list, &enic->admin_msg_list);
@@ -167,6 +176,7 @@ unsigned int enic_admin_rq_cq_service(struct enic *enic)
 	struct vnic_rq *rq = &enic->admin_rq;
 	struct cq_enet_rq_desc *rq_desc;
 	struct vnic_rq_buf *buf;
+	u16 sender_vlan;
 	u16 bwf, bytes_written;
 	unsigned int work = 0;
 	void *desc;
@@ -186,6 +196,14 @@ unsigned int enic_admin_rq_cq_service(struct enic *enic)
 		 */
 		dma_rmb();
 		buf = rq->to_clean;
+		rq_desc = desc;
+		sender_vlan = le16_to_cpu(rq_desc->vlan);
+
+		/* A V2 VF's only valid admin-channel peer is its PF. Drop any
+		 * other sender before malformed CQ state can trigger recovery.
+		 */
+		if (enic_is_sriov_vf_v2(enic) && sender_vlan != 0)
+			goto next_desc;
 
 		/* Decode the actual number of bytes hardware wrote into
 		 * the RX buffer.  buf->len is the static allocation size
@@ -193,11 +211,12 @@ unsigned int enic_admin_rq_cq_service(struct enic *enic)
 		 * beyond the actual DMA payload.  bytes_written_flags is at
 		 * the same offset in every cq_enet_rq_desc[_32|_64] variant.
 		 */
-		rq_desc = desc;
 		bwf = le16_to_cpu(rq_desc->bytes_written_flags);
 		bytes_written = bwf & CQ_ENET_RQ_DESC_BYTES_WRITTEN_MASK;
-		if (bytes_written > buf->len)
+		if (bytes_written > buf->len) {
+			enic_admin_rx_lost(enic);
 			goto next_desc;
+		}
 
 		dma_sync_single_for_cpu(&enic->pdev->dev,
 					buf->dma_addr, buf->len,
@@ -212,23 +231,22 @@ unsigned int enic_admin_rq_cq_service(struct enic *enic)
 		if (bwf & CQ_ENET_RQ_DESC_FLAGS_TRUNCATED) {
 			netdev_warn_once(enic->netdev,
 					 "admin RQ: truncated message dropped\n");
+			enic_admin_rx_lost(enic);
 			goto next_desc;
 		}
 		if (!(rq_desc->flags & CQ_ENET_RQ_DESC_FLAGS_FCS_OK)) {
 			netdev_warn_once(enic->netdev,
 					 "admin RQ: bad FCS, dropping message\n");
+			enic_admin_rx_lost(enic);
 			goto next_desc;
 		}
 
 		if (enic->admin_rq_handler) {
-			u16 sender_vlan;
-
 			/* Firmware sets the CQ VLAN field to identify the
 			 * sender: 0 = PF, 1-based = VF index.  Overwrite
 			 * the untrusted src_vnic_id in the MBOX header with
 			 * the hardware-verified value.
 			 */
-			sender_vlan = le16_to_cpu(rq_desc->vlan);
 			if (bytes_written >= sizeof(struct enic_mbox_hdr)) {
 				struct enic_mbox_hdr *hdr = buf->os_buf;
 
@@ -726,6 +744,11 @@ int enic_admin_channel_close(struct enic *enic)
 		enic_admin_teardown_intr(enic);
 		cancel_work_sync(&enic->link_notify_work);
 		cancel_work_sync(&enic->admin_msg_work);
+		/* admin_msg_work is the sole VF ACK producer. Drain it before
+		 * the ACK worker so no producer can race the final purge.
+		 */
+		if (enic_is_sriov_vf_v2(enic))
+			enic_mbox_vf_ack_cancel(enic);
 		enic_admin_msg_drain(enic);
 	}
 
@@ -771,6 +794,7 @@ int enic_admin_channel_close(struct enic *enic)
 	}
 
 	enic_admin_channel_release(enic);
+	WRITE_ONCE(enic->mbox_tx_poisoned, false);
 	mutex_unlock(&enic->mbox_lock);
 
 	/* Firmware rejection does not undermine the WQ/RQ proof. */
@@ -797,6 +821,7 @@ int enic_admin_channel_final_recheck(struct enic *enic)
 	}
 
 	enic_admin_channel_release(enic);
+	WRITE_ONCE(enic->mbox_tx_poisoned, false);
 	mutex_unlock(&enic->mbox_lock);
 	netdev_info(enic->netdev,
 		    "Admin queues stopped during final teardown; releasing DMA graph\n");
diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index e0908adfa7f0..99ec17ac44da 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -1719,16 +1719,18 @@ static void enic_notify_timer_start(struct enic *enic)
 	}
 }
 
+static int enic_admin_chan_reopen(struct enic *enic);
+
 static void enic_detach_after_recovery_failure(struct enic *enic)
 {
 	netif_device_detach(enic->netdev);
 	netif_carrier_off(enic->netdev);
 }
 
-/* rtnl lock is held, process context */
 static int enic_open(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
+	bool clear_cqs = false;
 	unsigned int i;
 	int stop_err = 0;
 	int err, ret;
@@ -1747,9 +1749,43 @@ static int enic_open(struct net_device *netdev)
 	/* Internal reopen paths also bypass the networking core's presence check. */
 	if (!netif_device_present(netdev))
 		return -ENODEV;
+	if (enic_is_sriov_vf_v2(enic)) {
+		WRITE_ONCE(enic->vf_rx_quarantined, true);
+		if (enic_admin_channel_is_quarantined(enic))
+			return -EBUSY;
+	}
+
+	/* A reply timeout invalidates the current request generation. Rebuild and
+	 * re-register before allocating datapath resources. A send timeout also
+	 * enters this path. Close releases it only after both queues stop;
+	 * otherwise it is retained for the final remove-time recheck.
+	 */
 	if (enic_is_sriov_vf_v2(enic) &&
-	    enic_admin_channel_is_quarantined(enic))
-		return -EBUSY;
+	    (READ_ONCE(enic->admin_chan_state) != ENIC_ADMIN_CHAN_LIVE ||
+	     READ_ONCE(enic->mbox_tx_poisoned) ||
+	     !READ_ONCE(enic->vf_registered) ||
+	     READ_ONCE(enic->vf_mbox_reconnect_required))) {
+		/* Re-registration makes the PF discard the old VF-requested
+		 * filters.  Clear the netdev-core synchronization state so the
+		 * receive-mode callback replays the current address lists.
+		 */
+		enic_reset_addr_lists(enic);
+		err = 0;
+		if (READ_ONCE(enic->admin_chan_state) != ENIC_ADMIN_CHAN_DOWN)
+			err = enic_admin_channel_close(enic);
+
+		/* Close has drained replies and link notifications from the
+		 * old channel. Discard their state even on a stop failure.
+		 */
+		WRITE_ONCE(enic->vf_registered, false);
+		enic_mbox_vf_link_state_reset(enic);
+		if (READ_ONCE(enic->admin_chan_state) != ENIC_ADMIN_CHAN_DOWN)
+			return err ?: -EBUSY;
+
+		err = enic_admin_chan_reopen(enic);
+		if (err)
+			return err;
+	}
 
 	err = enic_request_intr(enic);
 	if (err) {
@@ -1809,18 +1845,45 @@ static int enic_open(struct net_device *netdev)
 		netdev_err(netdev, "Failed to enable device: %d\n", err);
 		goto err_out_dev_enable;
 	}
+	if (enic_is_sriov_vf_v2(enic)) {
+		/* Keep RX gated until the final mailbox check. Hold the state
+		 * lock through the carrier transition so a later fault wins.
+		 */
+		spin_lock_bh(&enic->mbox_state_lock);
+		if (!READ_ONCE(enic->vf_registered) ||
+		    READ_ONCE(enic->mbox_send_disabled) ||
+		    READ_ONCE(enic->mbox_tx_poisoned) ||
+		    READ_ONCE(enic->vf_mbox_reconnect_required)) {
+			err = -EIO;
+		} else {
+			WRITE_ONCE(enic->vf_rx_quarantined, false);
+			enic_mbox_vf_link_state_set_running(enic, true);
+		}
+		spin_unlock_bh(&enic->mbox_state_lock);
+		if (err) {
+			netdev_err(netdev,
+				   "MBOX state changed during VF datapath open\n");
+			goto err_out_dev_disable;
+		}
+	}
 
 	for (i = 0; i < enic->intr_count; i++)
 		vnic_intr_unmask(&enic->intr[i]);
-
 	enic_notify_timer_start(enic);
 	enic_rfs_timer_start(enic);
-	if (enic_is_sriov_vf_v2(enic))
-		enic_mbox_vf_link_state_set_running(enic, true);
 	WRITE_ONCE(enic->datapath_open, true);
 
 	return 0;
 
+err_out_dev_disable:
+	/* The only caller reached this label after CMD_ENABLE succeeded. */
+	for (i = 0; i < enic->intr_count; i++) {
+		vnic_intr_mask(&enic->intr[i]);
+		(void)vnic_intr_masked(&enic->intr[i]);
+	}
+	enic_synchronize_irqs(enic);
+	clear_cqs = true;
+	enic_dev_disable(enic);
 err_out_dev_enable:
 	for (i = 0; i < enic->rq_count; i++)
 		napi_disable(&enic->napi[i]);
@@ -1846,8 +1909,17 @@ static int enic_open(struct net_device *netdev)
 			stop_err = ret;
 		}
 	}
-	if (stop_err)
+	if (stop_err) {
 		enic_detach_after_recovery_failure(enic);
+	} else if (clear_cqs) {
+		/* Every generic WQ/RQ stopped; old completions cannot be reused. */
+		for (i = 0; i < enic->wq_count; i++)
+			vnic_wq_clean(&enic->wq[i].vwq, enic_free_wq_buf);
+		for (i = 0; i < enic->cq_count; i++)
+			vnic_cq_clean(&enic->cq[i]);
+		for (i = 0; i < enic->intr_count; i++)
+			vnic_intr_clean(&enic->intr[i]);
+	}
 	enic_dev_notify_unset(enic);
 err_out_free_intr:
 	enic_unset_affinity_hint(enic);
@@ -1857,7 +1929,7 @@ static int enic_open(struct net_device *netdev)
 }
 
 /* rtnl lock is held, process context */
-static int enic_stop(struct net_device *netdev)
+static int __enic_stop(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
 	unsigned int i;
@@ -1937,6 +2009,11 @@ static int enic_stop(struct net_device *netdev)
 	return stop_err;
 }
 
+static int enic_stop(struct net_device *netdev)
+{
+	return __enic_stop(netdev);
+}
+
 static int _enic_change_mtu(struct net_device *netdev, int new_mtu)
 {
 	bool running = netif_running(netdev);
@@ -2072,10 +2149,18 @@ static int enic_dev_open(struct enic *enic)
 static int enic_dev_hang_reset_start(struct vnic_dev *vdev, int arg)
 {
 	struct enic *enic = vnic_dev_priv(vdev);
+	u64 a0 = (u32)arg, a1 = 0;
 	int err;
 
+	/* A V2 VF recovers with the hang-reset pair; issue CMD_HANG_RESET
+	 * directly to skip the generic helper's CMD_CAPABILITY round-trip on
+	 * the VF command path.
+	 */
 	spin_lock_bh(&enic->devcmd_lock);
-	err = vnic_dev_hang_reset(vdev, arg);
+	if (enic_is_sriov_vf_v2(enic))
+		err = vnic_dev_cmd(vdev, CMD_HANG_RESET, &a0, &a1, 1000);
+	else
+		err = vnic_dev_hang_reset(vdev, arg);
 	spin_unlock_bh(&enic->devcmd_lock);
 
 	return err;
@@ -2084,10 +2169,18 @@ static int enic_dev_hang_reset_start(struct vnic_dev *vdev, int arg)
 static int enic_dev_hang_reset_done(struct vnic_dev *vdev, int *done)
 {
 	struct enic *enic = vnic_dev_priv(vdev);
+	u64 a0 = 0, a1 = 0;
 	int err;
 
+	*done = 0;
 	spin_lock_bh(&enic->devcmd_lock);
-	err = vnic_dev_hang_reset_done(vdev, done);
+	if (enic_is_sriov_vf_v2(enic)) {
+		err = vnic_dev_cmd(vdev, CMD_HANG_RESET_STATUS, &a0, &a1, 1000);
+		if (!err)
+			*done = a0 == 0;
+	} else {
+		err = vnic_dev_hang_reset_done(vdev, done);
+	}
 	spin_unlock_bh(&enic->devcmd_lock);
 
 	return err;
@@ -2139,9 +2232,13 @@ static int enic_dev_hang_reset(struct enic *enic, bool *needs_init)
 {
 	int err;
 
+	*needs_init = false;
 	err = enic_dev_wait(enic->vdev, enic_dev_hang_reset_start,
 			    enic_dev_hang_reset_done, 0);
-	*needs_init = !err && vnic_dev_hang_reset_uses_soft_reset(enic->vdev);
+	if (!err && !enic_is_sriov_vf_v2(enic)) {
+		*needs_init =
+			vnic_dev_hang_reset_uses_soft_reset(enic->vdev);
+	}
 	if (err)
 		netdev_err(enic->netdev, "vNIC hang reset failed, err %d\n",
 			err);
@@ -2311,18 +2408,17 @@ static bool enic_control_dma_unresolved(struct enic *enic)
 	       READ_ONCE(enic->sriov_stats_dma_unresolved);
 }
 
-/* Re-establish the admin/MBOX channel after a reset has re-created the data
- * path.  Mirrors the relevant part of the probe / SR-IOV-enable sequence:
- * reinitialise MBOX and reopen the channel, then for a VF re-run the PF
- * handshake (the reset wiped the VF's admin QP, so the VF must register
- * again), or for a PF re-push the current link state to registered VFs.
+/* Rebuild the admin channel and VF registration before VF datapath open.
+ * The PF calls this after datapath open to replay its current link state.
+ * Return an error if the channel or the VF handshake fails.
  */
-static void enic_admin_chan_reopen(struct enic *enic)
+static int enic_admin_chan_reopen(struct enic *enic)
 {
+	u32 recovery_generation = 0;
 	int err;
 
-	if (enic_admin_channel_is_quarantined(enic))
-		return;
+	if (enic_control_dma_unresolved(enic))
+		return -EBUSY;
 
 	/* Install the MBOX receive handler and clear pending reply state before
 	 * opening the channel, so the handler is in place before the admin
@@ -2340,31 +2436,62 @@ static void enic_admin_chan_reopen(struct enic *enic)
 	 */
 	if (enic_is_sriov_vf_v2(enic))
 		WRITE_ONCE(enic->vf_registered, false);
+	if (enic_is_sriov_vf_v2(enic)) {
+		spin_lock_bh(&enic->mbox_state_lock);
+		recovery_generation = enic->vf_mbox_fault_generation;
+		spin_unlock_bh(&enic->mbox_state_lock);
+	}
 
 	err = enic_admin_channel_open(enic);
 	if (err) {
 		netdev_err(enic->netdev,
 			   "admin channel reopen after reset failed: %d\n", err);
-		return;
+		return err;
 	}
 
 	if (enic_is_sriov_vf_v2(enic)) {
 		err = enic_mbox_vf_capability_check(enic);
 		if (err) {
+			int close_err;
+
 			netdev_err(enic->netdev,
 				   "MBOX capability check after reset failed: %d\n",
 				   err);
-			enic_admin_channel_close(enic);
+			close_err = enic_admin_channel_close(enic);
 			WRITE_ONCE(enic->vf_registered, false);
-			return;
+			return close_err ?: err;
 		}
 		err = enic_mbox_vf_register(enic);
 		if (err) {
+			int close_err;
+
 			netdev_err(enic->netdev,
 				   "MBOX VF re-registration after reset failed: %d\n",
 				   err);
-			enic_admin_channel_close(enic);
+			close_err = enic_admin_channel_close(enic);
 			WRITE_ONCE(enic->vf_registered, false);
+			return close_err ?: err;
+		}
+		enic_reset_addr_lists(enic);
+		/* The handshake establishes a new protocol generation.
+		 * Keep RX gated until the final open check.
+		 */
+		spin_lock_bh(&enic->mbox_state_lock);
+		if (enic->vf_mbox_fault_generation != recovery_generation ||
+		    READ_ONCE(enic->mbox_tx_poisoned)) {
+			err = -EAGAIN;
+		} else {
+			WRITE_ONCE(enic->vf_mbox_reconnect_required, false);
+		}
+		spin_unlock_bh(&enic->mbox_state_lock);
+		if (err) {
+			int close_err;
+
+			netdev_warn(enic->netdev,
+				    "MBOX state changed during VF re-registration\n");
+			close_err = enic_admin_channel_close(enic);
+			WRITE_ONCE(enic->vf_registered, false);
+			return close_err ?: err;
 		}
 	} else {
 		/* The link came back up during enic_open() above while MBOX
@@ -2373,46 +2500,104 @@ static void enic_admin_chan_reopen(struct enic *enic)
 		 */
 		schedule_work(&enic->link_notify_work);
 	}
+
+	return 0;
+}
+
+static bool enic_vf_mbox_recovery_begin(struct enic *enic,
+					bool mailbox_recovery)
+{
+	bool claimed = false;
+
+	/* Reset workers claim ownership only after taking RTNL. This state
+	 * lock still makes the handoff atomic with mailbox fault producers.
+	 */
+	spin_lock_bh(&enic->mbox_state_lock);
+	/* Open may have consumed a queued mailbox fault while holding RTNL. */
+	if (!enic->vf_mbox_recovery_active &&
+	    (!mailbox_recovery ||
+	     READ_ONCE(enic->vf_mbox_reconnect_required) ||
+	     READ_ONCE(enic->mbox_tx_poisoned))) {
+		enic->vf_mbox_recovery_active = true;
+		WRITE_ONCE(enic->vf_rx_quarantined, true);
+		claimed = true;
+	}
+	spin_unlock_bh(&enic->mbox_state_lock);
+
+	return claimed;
+}
+
+static bool enic_vf_mbox_recovery_finish(struct enic *enic, bool succeeded)
+{
+	bool restart;
+
+	spin_lock_bh(&enic->mbox_state_lock);
+	/* Restart only for a fault still outstanding after recovery. Fresh
+	 * registration may already have consumed a fault from the old channel.
+	 * A failed handshake remains quarantined for an external recovery event.
+	 */
+	restart = succeeded &&
+		  (READ_ONCE(enic->vf_mbox_reconnect_required) ||
+		   READ_ONCE(enic->mbox_tx_poisoned));
+	enic->vf_mbox_recovery_active = false;
+	spin_unlock_bh(&enic->mbox_state_lock);
+
+	return restart;
 }
 
 static void enic_reset(struct work_struct *work)
 {
 	struct enic *enic = container_of(work, struct enic, reset);
-	int stop_err;
-	int err;
+	bool recovery_owned = false;
+	bool restart = false;
+	int stop_err = 0;
+	int err = 0;
 
 	if (!netif_running(enic->netdev))
 		return;
-
 	rtnl_lock();
-
 	if (!netif_running(enic->netdev) ||
 	    !netif_device_present(enic->netdev))
 		goto unlock;
 
-	/* Stop any activity from infiniband */
+	/* Serialize a live V2 VF protocol recovery and preserve its one bounded
+	 * late-fault follow-up.
+	 */
+	if (enic_is_sriov_vf_v2(enic)) {
+		recovery_owned = enic_vf_mbox_recovery_begin(enic, false);
+		if (!recovery_owned)
+			goto unlock;
+	}
+
+	/* Stop any activity from infiniband. */
 	enic_set_api_busy(enic, true);
 
-	/* Close the V2 admin/MBOX channel before the soft reset. Release its
-	 * DMA resources only after both queues report stopped; otherwise
-	 * quarantine the channel and abandon the reset.
+	/* Close the admin channel before reset without sending DEL_MAC; reset and
+	 * fresh registration discard the old VF-requested state. Release its DMA
+	 * resources only after both queues report stopped. Otherwise quarantine
+	 * the channel and abandon the reset.
 	 */
 	if (enic_has_admin_chan(enic)) {
-		enic_admin_channel_close(enic);
+		int close_err = enic_admin_channel_close(enic);
+
+		if (close_err && enic_admin_channel_is_quarantined(enic))
+			netdev_err(enic->netdev,
+				   "Admin queue did not stop: %d\n", close_err);
+		else if (close_err)
+			netdev_warn(enic->netdev,
+				    "Admin QP disable returned: %d\n",
+				    close_err);
 		/* Channel close has drained registration replies. */
 		if (enic_is_sriov_vf_v2(enic))
 			WRITE_ONCE(enic->vf_registered, false);
 	}
-	if (enic_admin_channel_is_quarantined(enic)) {
-		/* Core close excludes netpoll and clears __LINK_STATE_START first. */
-		dev_close(enic->netdev);
-		goto reset_out;
-	}
+	if (READ_ONCE(enic->datapath_open))
+		stop_err = __enic_stop(enic->netdev);
 
-	stop_err = enic_stop(enic->netdev);
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_reset(enic);
 	if (stop_err || enic_control_dma_unresolved(enic)) {
+		err = stop_err ?: -EBUSY;
 		netdev_err(enic->netdev,
 			   "Recovery blocked after close (datapath stop %d)\n",
 			   stop_err);
@@ -2424,6 +2609,17 @@ static void enic_reset(struct work_struct *work)
 		enic_detach_after_recovery_failure(enic);
 		goto reset_out;
 	}
+	/* Recreate the V2 VF LIF before restoring queue resources. */
+	if (enic_is_sriov_vf_v2(enic)) {
+		err = enic_vnic_dev_init(enic);
+		if (err) {
+			netdev_err(enic->netdev,
+				   "vNIC init after soft reset failed: %d\n",
+				   err);
+			enic_detach_after_recovery_failure(enic);
+			goto reset_out;
+		}
+	}
 
 	enic_reset_addr_lists(enic);
 	enic_init_vnic_resources(enic);
@@ -2431,23 +2627,44 @@ static void enic_reset(struct work_struct *work)
 	enic_dev_set_ig_vlan_rewrite_mode(enic);
 	enic_ext_cq(enic);
 
+	/* A V2 VF registers with the PF before reopening its datapath.
+	 * A V2 PF rebuilds its admin channel after datapath open.
+	 */
+	if (enic_is_sriov_vf_v2(enic)) {
+		err = enic_admin_chan_reopen(enic);
+		if (err)
+			goto reset_out;
+	}
+
 	err = enic_open(enic->netdev);
 	if (err) {
+		if (enic_is_sriov_vf_v2(enic) && enic_has_admin_chan(enic)) {
+			int close_err = enic_admin_channel_close(enic);
+
+			WRITE_ONCE(enic->vf_registered, false);
+			if (close_err)
+				netdev_warn(enic->netdev,
+					    "Admin close after datapath reopen failure returned: %d\n",
+					    close_err);
+		}
 		netdev_err(enic->netdev,
 			   "Failed to reopen datapath after reset: %d\n", err);
 		goto reset_out;
 	}
 
-	/* Re-establish the admin/MBOX channel after the data path is back up.
-	 * It was fully torn down by enic_admin_channel_close() above;
-	 * enic_admin_chan_reopen() reopens it and, for a PF re-pushes link
-	 * state, or for a VF re-runs the probe-time PF handshake.
+	/* A PF reopens its admin channel after the datapath and re-pushes link
+	 * state.  The VF handshake, which open depends on, completed above.
 	 */
-	if (enic_has_admin_chan(enic))
-		enic_admin_chan_reopen(enic);
-	if (enic_is_sriov_vf_v2(enic) &&
-	    enic_admin_channel_is_quarantined(enic))
-		dev_close(enic->netdev);
+	if (enic_has_admin_chan(enic) && !enic_is_sriov_vf_v2(enic)) {
+		int admin_err = enic_admin_chan_reopen(enic);
+
+		if (admin_err)
+			netdev_err(enic->netdev,
+				   "Failed to reopen PF admin channel after reset: %d\n",
+				   admin_err);
+		if (!err)
+			err = admin_err;
+	}
 
 reset_out:
 	/* Allow infiniband to fiddle with the device again */
@@ -2456,55 +2673,76 @@ static void enic_reset(struct work_struct *work)
 	call_netdevice_notifiers(NETDEV_REBOOT, enic->netdev);
 
 unlock:
+	if (recovery_owned)
+		restart = enic_vf_mbox_recovery_finish(enic,
+						       !err &&
+						       !enic_control_dma_unresolved(enic));
 	rtnl_unlock();
+	if (restart)
+		schedule_work(&enic->vf_mbox_recovery_work);
 }
 
-static void enic_tx_hang_reset(struct work_struct *work)
+static void enic_hang_reset(struct enic *enic, bool mailbox_recovery)
 {
-	struct enic *enic = container_of(work, struct enic, tx_hang_reset);
+	bool recovery_owned = false;
+	bool restart = false;
 	bool needs_init;
-	int stop_err;
-	int err;
+	int stop_err = 0;
+	int err = 0;
 
 	rtnl_lock();
-
 	if (!netif_running(enic->netdev) ||
 	    !netif_device_present(enic->netdev))
 		goto unlock;
+	if (enic_is_sriov_vf_v2(enic)) {
+		recovery_owned = enic_vf_mbox_recovery_begin(enic,
+							     mailbox_recovery);
+		if (!recovery_owned)
+			goto unlock;
+	}
 
-	/* Stop any activity from infiniband */
+	/* Stop any activity from infiniband. */
 	enic_set_api_busy(enic, true);
 
-	/* Close the V2 admin/MBOX channel before the hang reset. Release its
-	 * DMA resources only after both queues report stopped; otherwise
-	 * quarantine the channel and abandon the reset.
+	/* Report an actual Tx hang before stopping and cleaning its queue. Mailbox
+	 * recovery reuses the VF-allowed hang-reset pair but must not report a
+	 * spurious Tx hang. As in the soft-reset path, skip DEL_MAC because reset
+	 * and fresh registration are the cleanup boundary. Release admin DMA only
+	 * after both queues report stopped; otherwise quarantine the channel and
+	 * abandon the reset.
 	 */
+	if (!mailbox_recovery)
+		enic_dev_hang_notify(enic);
 	if (enic_has_admin_chan(enic)) {
-		enic_admin_channel_close(enic);
+		int close_err = enic_admin_channel_close(enic);
+
+		if (close_err && enic_admin_channel_is_quarantined(enic))
+			netdev_err(enic->netdev,
+				   "Admin queue did not stop: %d\n", close_err);
+		else if (close_err)
+			netdev_warn(enic->netdev,
+				    "Admin QP disable returned: %d\n",
+				    close_err);
 		/* Channel close has drained registration replies. */
 		if (enic_is_sriov_vf_v2(enic))
 			WRITE_ONCE(enic->vf_registered, false);
 	}
-	if (enic_admin_channel_is_quarantined(enic)) {
-		dev_close(enic->netdev);
-		goto reset_out;
-	}
-
-	enic_dev_hang_notify(enic);
-	stop_err = enic_stop(enic->netdev);
+	if (READ_ONCE(enic->datapath_open))
+		stop_err = __enic_stop(enic->netdev);
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_reset(enic);
 	if (stop_err || enic_control_dma_unresolved(enic)) {
+		err = stop_err ?: -EBUSY;
 		netdev_err(enic->netdev,
 			   "Recovery blocked after close (datapath stop %d)\n",
 			   stop_err);
-		goto reset_out;
+		goto hang_reset_out;
 	}
 
 	err = enic_dev_hang_reset(enic, &needs_init);
 	if (err) {
 		enic_detach_after_recovery_failure(enic);
-		goto reset_out;
+		goto hang_reset_out;
 	}
 	/* Native HANG_RESET preserves firmware's desired admin state and the
 	 * firmware reinitializes it.  Only the legacy SOFT_RESET fallback sets
@@ -2517,42 +2755,80 @@ static void enic_tx_hang_reset(struct work_struct *work)
 				   "vNIC init after hang reset failed: %d\n",
 				   err);
 			enic_detach_after_recovery_failure(enic);
-			goto reset_out;
+			goto hang_reset_out;
 		}
 	}
-
 	enic_reset_addr_lists(enic);
 	enic_init_vnic_resources(enic);
 	enic_set_rss_nic_cfg(enic);
 	enic_dev_set_ig_vlan_rewrite_mode(enic);
 	enic_ext_cq(enic);
 
+	if (enic_is_sriov_vf_v2(enic)) {
+		err = enic_admin_chan_reopen(enic);
+		if (err)
+			goto hang_reset_out;
+	}
+
 	err = enic_open(enic->netdev);
 	if (err) {
+		if (enic_is_sriov_vf_v2(enic) && enic_has_admin_chan(enic)) {
+			int close_err = enic_admin_channel_close(enic);
+
+			WRITE_ONCE(enic->vf_registered, false);
+			if (close_err)
+				netdev_warn(enic->netdev,
+					    "Admin close after datapath reopen failure returned: %d\n",
+					    close_err);
+		}
 		netdev_err(enic->netdev,
 			   "Failed to reopen datapath after hang reset: %d\n", err);
-		goto reset_out;
+		goto hang_reset_out;
 	}
 
-	/* Re-establish the admin/MBOX channel after the data path is back up.
-	 * It was fully torn down by enic_admin_channel_close() above;
-	 * enic_admin_chan_reopen() reopens it and, for a PF re-pushes link
-	 * state, or for a VF re-runs the probe-time PF handshake.
+	/* A PF reopens its admin channel after the datapath and re-pushes link
+	 * state.  The VF handshake, which open depends on, completed above.
 	 */
-	if (enic_has_admin_chan(enic))
-		enic_admin_chan_reopen(enic);
-	if (enic_is_sriov_vf_v2(enic) &&
-	    enic_admin_channel_is_quarantined(enic))
-		dev_close(enic->netdev);
+	if (enic_has_admin_chan(enic) && !enic_is_sriov_vf_v2(enic)) {
+		int admin_err = enic_admin_chan_reopen(enic);
 
-reset_out:
+		if (admin_err)
+			netdev_err(enic->netdev,
+				   "Failed to reopen PF admin channel after hang reset: %d\n",
+				   admin_err);
+		if (!err)
+			err = admin_err;
+	}
+
+hang_reset_out:
 	/* Allow infiniband to fiddle with the device again */
 	enic_set_api_busy(enic, false);
 
 	call_netdevice_notifiers(NETDEV_REBOOT, enic->netdev);
 
 unlock:
+	if (recovery_owned)
+		restart = enic_vf_mbox_recovery_finish(enic,
+						       !err &&
+						       !enic_control_dma_unresolved(enic));
 	rtnl_unlock();
+	if (restart)
+		schedule_work(&enic->vf_mbox_recovery_work);
+}
+
+static void enic_tx_hang_reset(struct work_struct *work)
+{
+	struct enic *enic = container_of(work, struct enic, tx_hang_reset);
+
+	enic_hang_reset(enic, false);
+}
+
+static void enic_vf_mbox_recovery_work(struct work_struct *work)
+{
+	struct enic *enic = container_of(work, struct enic,
+					vf_mbox_recovery_work);
+
+	enic_hang_reset(enic, true);
 }
 
 static int enic_set_intr_mode(struct enic *enic)
@@ -3442,6 +3718,7 @@ static int enic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	enic_rfs_flw_tbl_init(enic);
 	INIT_WORK(&enic->reset, enic_reset);
 	INIT_WORK(&enic->tx_hang_reset, enic_tx_hang_reset);
+	INIT_WORK(&enic->vf_mbox_recovery_work, enic_vf_mbox_recovery_work);
 	INIT_WORK(&enic->change_mtu_work, enic_change_mtu_work);
 
 	for (i = 0; i < enic->wq_count; i++)
@@ -3618,6 +3895,7 @@ static void enic_remove(struct pci_dev *pdev)
 
 		disable_work_sync(&enic->reset);
 		disable_work_sync(&enic->tx_hang_reset);
+		disable_work_sync(&enic->vf_mbox_recovery_work);
 		disable_work_sync(&enic->change_mtu_work);
 		rtnl_lock();
 		netif_device_detach(netdev);
diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.c b/drivers/net/ethernet/cisco/enic/enic_mbox.c
index d1b6f13c8002..3579d2980a24 100644
--- a/drivers/net/ethernet/cisco/enic/enic_mbox.c
+++ b/drivers/net/ethernet/cisco/enic/enic_mbox.c
@@ -18,6 +18,8 @@
 #define ENIC_MBOX_POLL_TIMEOUT_US	5000000
 #define ENIC_MBOX_POLL_INTERVAL_US	100
 
+static void enic_mbox_vf_kick_recovery(struct enic *enic);
+
 static void enic_mbox_fill_hdr(struct enic *enic, struct enic_mbox_hdr *hdr,
 			       u8 msg_type,
 			       u16 dst_vnic_id, u16 msg_len, u64 msg_num)
@@ -43,6 +45,7 @@ static int enic_mbox_send_msg_id(struct enic *enic, u8 msg_type,
 	size_t total_len = sizeof(struct enic_mbox_hdr) + payload_len;
 	struct vnic_wq *wq = &enic->admin_wq;
 	struct wq_enet_desc *desc;
+	bool vf_timeout_recovery = false;
 	bool reply_expected = false;
 	unsigned long timeout;
 	dma_addr_t dma_addr;
@@ -157,7 +160,20 @@ static int enic_mbox_send_msg_id(struct enic *enic, u8 msg_type,
 		 * or free the buffer: the device may still DMA from dma_addr.
 		 * Mark the channel unusable so no further sends are attempted.
 		 */
+		spin_lock_bh(&enic->mbox_state_lock);
 		WRITE_ONCE(enic->mbox_send_disabled, true);
+		WRITE_ONCE(enic->mbox_tx_poisoned, true);
+		if (enic_is_sriov_vf_v2(enic)) {
+			/* The request may have changed PF receive policy even though
+			 * local descriptor ownership is still uncertain. Fail the VF
+			 * closed and do not turn this into an ordinary protocol
+			 * reconnect; the admin-channel lifecycle owns final reclamation.
+			 */
+			WRITE_ONCE(enic->vf_rx_quarantined, true);
+			enic->vf_mbox_fault_generation++;
+			vf_timeout_recovery = true;
+		}
+		spin_unlock_bh(&enic->mbox_state_lock);
 	}
 
 	netdev_dbg(enic->netdev,
@@ -174,6 +190,8 @@ static int enic_mbox_send_msg_id(struct enic *enic, u8 msg_type,
 		spin_unlock_bh(&enic->mbox_state_lock);
 	}
 	mutex_unlock(&enic->mbox_lock);
+	if (vf_timeout_recovery)
+		enic_mbox_vf_kick_recovery(enic);
 	return err;
 }
 
@@ -192,6 +210,105 @@ static int enic_mbox_send_reply(struct enic *enic, u8 msg_type,
 				     payload_len, msg_num, true, 0);
 }
 
+struct enic_mbox_vf_ack {
+	struct list_head list;
+	u64 msg_num;
+	u16 ret_major;
+	u8 msg_type;
+};
+
+static void enic_mbox_vf_ack_work(struct work_struct *work)
+{
+	struct enic *enic = container_of(work, struct enic, vf_ack_work);
+	struct enic_mbox_vf_ack *pending;
+
+	for (;;) {
+		struct enic_mbox_generic_reply ack = {};
+		u8 msg_type;
+		int err;
+
+		spin_lock_bh(&enic->vf_ack_lock);
+		if (list_empty(&enic->vf_ack_list)) {
+			spin_unlock_bh(&enic->vf_ack_lock);
+			break;
+		}
+		pending = list_first_entry(&enic->vf_ack_list,
+					   struct enic_mbox_vf_ack, list);
+		list_del(&pending->list);
+		enic->vf_ack_count--;
+		spin_unlock_bh(&enic->vf_ack_lock);
+
+		if (READ_ONCE(enic->mbox_send_disabled)) {
+			kfree(pending);
+			continue;
+		}
+
+		msg_type = pending->msg_type;
+		ack.ret_major = cpu_to_le16(pending->ret_major);
+		err = enic_mbox_send_reply(enic, msg_type, ENIC_MBOX_DST_PF,
+					   &ack, sizeof(ack), pending->msg_num);
+		kfree(pending);
+		if (err && net_ratelimit())
+			netdev_warn(enic->netdev,
+				    "MBOX: failed to send ACK type %u: %d\n",
+				    msg_type, err);
+	}
+}
+
+static void enic_mbox_vf_queue_ack(struct enic *enic, u8 msg_type,
+				   u64 msg_num, u16 ret_major)
+{
+	struct enic_mbox_vf_ack *pending;
+
+	if (READ_ONCE(enic->mbox_send_disabled))
+		return;
+	pending = kmalloc_obj(*pending, GFP_ATOMIC);
+	if (!pending) {
+		if (net_ratelimit())
+			netdev_warn(enic->netdev,
+				    "MBOX: dropping ACK type %u: no memory\n",
+				    msg_type);
+		return;
+	}
+	pending->msg_num = msg_num;
+	pending->ret_major = ret_major;
+	pending->msg_type = msg_type;
+
+	spin_lock_bh(&enic->vf_ack_lock);
+	if (READ_ONCE(enic->mbox_send_disabled) ||
+	    enic->vf_ack_count >= ENIC_ADMIN_DESC_COUNT) {
+		spin_unlock_bh(&enic->vf_ack_lock);
+		kfree(pending);
+		if (net_ratelimit())
+			netdev_warn(enic->netdev,
+				    "MBOX: dropping ACK type %u: queue unavailable\n",
+				    msg_type);
+		return;
+	}
+	list_add_tail(&pending->list, &enic->vf_ack_list);
+	enic->vf_ack_count++;
+	spin_unlock_bh(&enic->vf_ack_lock);
+	schedule_work(&enic->vf_ack_work);
+}
+
+void enic_mbox_vf_ack_cancel(struct enic *enic)
+{
+	struct enic_mbox_vf_ack *pending, *tmp;
+	LIST_HEAD(discard);
+
+	if (!enic->mbox_initialized)
+		return;
+	cancel_work_sync(&enic->vf_ack_work);
+	spin_lock_bh(&enic->vf_ack_lock);
+	list_splice_init(&enic->vf_ack_list, &discard);
+	enic->vf_ack_count = 0;
+	spin_unlock_bh(&enic->vf_ack_lock);
+	list_for_each_entry_safe(pending, tmp, &discard, list) {
+		list_del(&pending->list);
+		kfree(pending);
+	}
+}
+
 static int enic_mbox_vf_send_request(struct enic *enic, u8 request_type,
 				     u8 expected_reply, void *payload,
 				     u16 payload_len)
@@ -201,6 +318,34 @@ static int enic_mbox_vf_send_request(struct enic *enic, u8 request_type,
 				     expected_reply);
 }
 
+static void enic_mbox_vf_mark_reconnect_locked(struct enic *enic,
+					       bool registration_lost)
+{
+	lockdep_assert_held(&enic->mbox_state_lock);
+
+	if (registration_lost)
+		WRITE_ONCE(enic->vf_registered, false);
+	enic->vf_mbox_fault_generation++;
+	WRITE_ONCE(enic->vf_mbox_reconnect_required, true);
+	WRITE_ONCE(enic->mbox_send_disabled, true);
+	WRITE_ONCE(enic->vf_rx_quarantined, true);
+}
+
+static void enic_mbox_vf_kick_recovery(struct enic *enic)
+{
+	bool schedule = false;
+
+	enic_mbox_vf_link_state_set_running(enic, false);
+
+	spin_lock_bh(&enic->mbox_state_lock);
+	if (!enic->vf_mbox_recovery_active && netif_running(enic->netdev))
+		schedule = true;
+	spin_unlock_bh(&enic->mbox_state_lock);
+
+	if (schedule)
+		schedule_work(&enic->vf_mbox_recovery_work);
+}
+
 static int enic_mbox_wait_reply(struct enic *enic, unsigned long timeout_ms)
 {
 	unsigned long left;
@@ -211,9 +356,9 @@ static int enic_mbox_wait_reply(struct enic *enic, unsigned long timeout_ms)
 	if (left)
 		return 0;
 
-	/* Invalidate a request that the handler has not already accepted.  A
-	 * delayed reply cannot match a later request because message numbers are
-	 * monotonic across channel reopen.
+	/* Invalidate a request that the handler has not already accepted. Whether
+	 * losing the reply invalidates the current protocol generation is an
+	 * operation-specific decision made by the caller.
 	 */
 	spin_lock_bh(&enic->mbox_state_lock);
 	if (enic->mbox_expected_reply) {
@@ -476,9 +621,8 @@ static void enic_mbox_vf_handle_link_state(struct enic *enic, void *payload,
 					   u64 msg_num)
 {
 	struct enic_mbox_pf_link_state_notif_msg *notif = payload;
-	struct enic_mbox_pf_link_state_ack_msg ack = {};
 	u32 link_state = le32_to_cpu(notif->link_state);
-	int err;
+	u16 ret_major = 0;
 
 	spin_lock_bh(&enic->vf_link_state_lock);
 	switch (link_state) {
@@ -499,16 +643,16 @@ static void enic_mbox_vf_handle_link_state(struct enic *enic, void *payload,
 	default:
 		netdev_warn(enic->netdev, "MBOX: unknown link state %u\n",
 			    link_state);
-		ack.ack.ret_major = cpu_to_le16(ENIC_MBOX_ERR_GENERIC);
+		ret_major = ENIC_MBOX_ERR_GENERIC;
 		break;
 	}
 	spin_unlock_bh(&enic->vf_link_state_lock);
 
-	err = enic_mbox_send_reply(enic, ENIC_MBOX_PF_LINK_STATE_ACK,
-				   ENIC_MBOX_DST_PF, &ack, sizeof(ack), msg_num);
-	if (err && net_ratelimit())
-		netdev_warn(enic->netdev,
-			    "MBOX: failed to send link state ACK: %d\n", err);
+	/* Notification dispatch must not wait behind a synchronous request send:
+	 * its matching reply may be queued behind this notification.
+	 */
+	enic_mbox_vf_queue_ack(enic, ENIC_MBOX_PF_LINK_STATE_ACK, msg_num,
+			       ret_major);
 }
 
 void enic_mbox_vf_link_state_reset(struct enic *enic)
@@ -533,6 +677,17 @@ void enic_mbox_vf_link_state_set_running(struct enic *enic, bool running)
 	spin_unlock_bh(&enic->vf_link_state_lock);
 }
 
+void enic_mbox_vf_require_reconnect(struct enic *enic)
+{
+	/* A fresh REGISTER transaction lets the PF discard any VF-requested
+	 * configuration whose final state became uncertain.
+	 */
+	spin_lock_bh(&enic->mbox_state_lock);
+	enic_mbox_vf_mark_reconnect_locked(enic, false);
+	spin_unlock_bh(&enic->mbox_state_lock);
+	enic_mbox_vf_kick_recovery(enic);
+}
+
 static bool enic_mbox_vf_payload_ok(struct enic *enic, u8 msg_type,
 				    u16 payload_len, size_t min_len)
 {
@@ -608,6 +763,8 @@ static void enic_mbox_recv_handler(struct enic *enic, void *buf,
 			netdev_warn(enic->netdev,
 				    "MBOX: truncated message (len %u < %zu)\n",
 				    len, sizeof(*hdr));
+		if (!enic->vf_state)
+			enic_mbox_vf_require_reconnect(enic);
 		return;
 	}
 
@@ -764,7 +921,12 @@ void enic_mbox_init(struct enic *enic)
 		mutex_init(&enic->vf_mbox_request_lock);
 		init_completion(&enic->mbox_comp);
 		spin_lock_init(&enic->mbox_state_lock);
+		spin_lock_init(&enic->vf_ack_lock);
+		INIT_LIST_HEAD(&enic->vf_ack_list);
+		INIT_WORK(&enic->vf_ack_work, enic_mbox_vf_ack_work);
 		enic->mbox_msg_num = 0;
+		if (enic_is_sriov_vf_v2(enic))
+			WRITE_ONCE(enic->vf_rx_quarantined, true);
 		enic->mbox_initialized = true;
 	} else {
 		reinit_completion(&enic->mbox_comp);
diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.h b/drivers/net/ethernet/cisco/enic/enic_mbox.h
index 60409bad2f28..37bc41a900f4 100644
--- a/drivers/net/ethernet/cisco/enic/enic_mbox.h
+++ b/drivers/net/ethernet/cisco/enic/enic_mbox.h
@@ -90,6 +90,8 @@ int enic_mbox_send_msg(struct enic *enic, u8 msg_type, u16 dst_vnic_id,
 int enic_mbox_send_link_state(struct enic *enic, u16 vf_id, u32 link_state);
 void enic_mbox_vf_link_state_reset(struct enic *enic);
 void enic_mbox_vf_link_state_set_running(struct enic *enic, bool running);
+void enic_mbox_vf_ack_cancel(struct enic *enic);
+void enic_mbox_vf_require_reconnect(struct enic *enic);
 int enic_mbox_vf_capability_check(struct enic *enic);
 int enic_mbox_vf_register(struct enic *enic);
 int enic_mbox_vf_unregister(struct enic *enic);
diff --git a/drivers/net/ethernet/cisco/enic/enic_rq.c b/drivers/net/ethernet/cisco/enic/enic_rq.c
index ccbf5c9a21d0..80fe7e819c37 100644
--- a/drivers/net/ethernet/cisco/enic/enic_rq.c
+++ b/drivers/net/ethernet/cisco/enic/enic_rq.c
@@ -330,8 +330,6 @@ static void enic_rq_indicate_buf(struct enic *enic, struct vnic_rq *rq,
 	u16 bytes_written, vlan_tci, checksum;
 	u32 rss_hash;
 
-	rqstats->packets++;
-
 	cq_enet_rq_desc_dec((struct cq_enet_rq_desc *)cq_desc, &ingress_port,
 			    &fcoe, &eop, &sop, &rss_type, &csum_not_calc,
 			    &rss_hash, &bytes_written, &packet_error,
@@ -340,8 +338,15 @@ static void enic_rq_indicate_buf(struct enic *enic, struct vnic_rq *rq,
 			    &tcp_udp_csum_ok, &udp, &tcp, &ipv4_csum_ok, &ipv6,
 			    &ipv4, &ipv4_fragment, &fcs_ok);
 
-	if (enic_rq_pkt_error(rq, packet_error, fcs_ok, bytes_written))
+	if (enic_rq_pkt_error(rq, packet_error, fcs_ok, bytes_written)) {
+		rqstats->packets++;
+		return;
+	}
+	if (unlikely(READ_ONCE(enic->vf_rx_quarantined))) {
+		dev_core_stats_rx_dropped_inc(enic->netdev);
 		return;
+	}
+	rqstats->packets++;
 
 	if (eop && bytes_written > 0) {
 		/* Good receive

-- 
2.43.0

