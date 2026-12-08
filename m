Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689615;
	b=cwys476RlFJz2djabVqzIVj7SmQjYrUNEfTA2vJ3eYbFDnOm8yuMWom9v3/1UWKI8mEW
	 jdQKnZ10L3TwDtodRnxsYxL1oFXKabVss5DjBFrx1kYsOG4MFV3Ie7fsTobOeTCllAurL
	 o4OhJnQX/aGc0urbZ+K2lGDM8UGBUf8qEFgLcIw/w++CxAu8RTdt2/wU+gqC4BnNZuRUe
	 nZam93QXLl5oZa8tarEMcRsRnf0IQHSEiwcNReeKLpgB6aDz6ExdSm7QWqwpRTw493wUf
	 mKotwC6g9hCuz5qQaZED5LWNIA/V4nhV3P3w0MPBGBDNq4DUEEXVL7ldsxkEMwMGtdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689615;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X4JIlikqvLSlTKTIsbuFkYzGFsVHmwC2OMeZsw+m01Q=;
	b=04vR8/643g8pwYJsieJgcI0K6CF4fzjI4XwqV5Pt3j1P2KJV0UdDZDnb0MzZ8Qim/U6q
	 TmYyN6Ag6dCNCnuGWf2E9LiJBRb9F+N65N3CBm+47Q8IFdHhn8+YTfFWxop0Pex5pDuEs
	 oJUV/DOoBHEXZ7+/AbEsmvYIdBY2l30Ou7bMpd70qH7wm6LtdDJd8ee7WC8jCs9+cZott
	 DC8rITAXWNTdT5ynPvrQm9lbhaToq8mxS/2OpwN5154xw2d+8oaSewnUmj35pmAXVZFR+
	 QHnQR8aeoDAKUzs+C3AcRvNrmZzsIT4Ap/TUcMNv1zKJNveJ1Q5Lwrb+H9foNCQM/NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBVFEBZc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E21606A32F;
	Tue,  8 Dec 2026 00:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBVFEBZc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796689615;
	b=BZnMI6wzEsTsVlNtbJ++fzBTMSalSreaLWVzpVHJqrs233UM1LqIkfaXNO+ZJ1NzeM1x
	 +2CfF/OVjpHI15zLwGVEnvLyjgYrelnipz8ii+8NOi9clOIq9BGn1zisGLd32NMyGieSF
	 n6imN8jsDD5FGYjLEHdf9s2bYGIfktnRBpQmDOwvVXSuHYd9ZVMV2FHjWJNk7hLNw22+e
	 L/d8GjE50vYOYCPrzxhHfE2EzQYFoNHIshi8GbhsVJyqV9FIVfN3HLfXtMCUjeEgZh9UX
	 zKhy19qD441VZIL3cnyfqOCVsFqAtnppq1cPoFtdS7d9Abu1RkMJEgYtPAP8e93P+aQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689615;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X4JIlikqvLSlTKTIsbuFkYzGFsVHmwC2OMeZsw+m01Q=;
	b=G8BrQHyCDp2gE9tFIi7d3PTDgGjh181Jn1SbtbW85NYzBx3/JnHOvA+OWyz9EbohNFMt
	 Aknhz6mfdhh4/wYGz2KrTC4Bb1p2jB+qyGMUN9lfx2h2faJBfbYn1tjeT2rCMOMtuX8r/
	 loiqQ7FTzbuoCoogTC89B3ls9xK0onnKYirIBmhinCBqtTZSeJVXVFMGPbhaTMsx5HDd5
	 H91R8dJagaLJRYrH1ONGEjNDQsLaT0UZ99DwIE/owv9jjaUI+nndZ9TZo2hTBggRWKJ1t
	 WVKAI5svh5Ko3ba4zMRGTJUgQCLG178EOM1JCHmZya/ymybd4ur1vB6cwSOZ7v3XP2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C95161F00A04;
	Tue,  8 Dec 2026 00:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689615;
	bh=X4JIlikqvLSlTKTIsbuFkYzGFsVHmwC2OMeZsw+m01Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QBVFEBZct5gQqva+0NUmxhqKSrFepw3K+zp2cZBoN4Kg9yqaA9TDHWl9mBI67YTRT
	 gxyqlu2qyynD8tNTVCR6jTyGcAA5sc71syq2cOaoeVURZmXgWytltA9l2lh1IwMN3h
	 Jx+k7Dr66bf82slsfhpPaG2Cu0yDPXwH7mLekZ3Wv2LjxS6MB0H2abbB8HlaNM11s1
	 x9rnYzRYOwtXmjJ+PUigsNKgIbdm3hEYuxXLi71KMrZuaUPYyzbSz9ydD1tpYzedMl
	 /EuZae6Pf+nCndMOrkUQobLVLx2fEr3oi1H3AkKIgbdg2aX8GxdvYEe29By8+dEg2Y
	 ZZxFWN3dudCrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 347A750FF4;
	Tue,  8 Dec 2026 00:26:53 +0000 (UTC)
From: Bernd Schubert via B4 Relay <devnull+bernd.bsbernd.com@kernel.org>
Date: Tue, 08 Dec 2026 01:26:40 +0100
Subject: [PATCH 9/9] fuse-uring: reject a commit that arrives before the
 fetch cmd completed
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
Message-Id: <20261208-fuse-fixes-for-7-5-v1-9-eb4f38af7c76@bsbernd.com>
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
To: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
 Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <mszeredi@redhat.com>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
 Bernd Schubert <bernd@bsbernd.com>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=3827; i=bernd@bsbernd.com;
 h=from:subject:message-id;
 bh=IHjOA1jYX1vBteeGfBkQBicbK1sz4t3RnLeQJa7OtF8=;
 b=owGbwMvMwCFm9Dnz3fRepz+Mp9WSGLLF/U7pqzUWy8ssKCycqBuza7+tptzPBYVVGfefqr2/s
 UpqkfWjjlIWBjEOBlkxRZYuiT22U/7xyap9XX8dZg4rE8gQBi5OAZjI/MsM/4w2HRLMTpSOnPZz
 X+qXXadbNpde8VdRMO/uuneu4eE1i7eMDKeV70y9/yBN6IiGvvAy92eh3x/9OaGopja5O3COqPa
 WRdwA
X-Developer-Key: i=bernd@bsbernd.com; a=openpgp;
 fpr=8A18BC3D94FE0E1D26F5AFD732F369EE978D42FC
X-Endpoint-Received: by B4 Relay for bernd@bsbernd.com/default with
 auth_id=772
X-Original-From: Bernd Schubert <bernd@bsbernd.com>
Reply-To: bernd@bsbernd.com
Content-Transfer-Encoding: 7bit

From: Bernd Schubert <bernd@bsbernd.com>

Without this patch fuse_uring_send() moves an entry to FRRS_USERSPACE
and its request to the processing queue before io_uring_cmd_done()
completes the fetch cmd. A fuse server that guesses the unique of the
request can commit it in that window, while the fetch cmd is still on
the io-uring cancelable list.
This should not be a problem in general, but is still unusual an might
provoke issues.

A correct fuse server cannot commit in that window. The server learns
the unique only from the CQE of the fetch cmd, and io-uring posts that
CQE only after fuse_uring_send() returned:
- fuse_uring_send() runs when io-uring issues a commit SQE, or from
  fuse-uring task work. fuse_uring_cmd() moves an SQE that io-wq
  issued to task work first.
- In both cases issue_flags has IO_URING_F_COMPLETE_DEFER. io_queue_sqe()
  in io_uring/io_uring.c sets it at issue, and task work uses
  IO_URING_CMD_TASK_WORK_ISSUE_FLAGS from include/linux/io_uring/cmd.h.
- With that flag __io_uring_cmd_done() in io_uring/uring_cmd.c calls
  io_req_complete_defer(), which only adds the request to a list.
- io_submit_flush_completions() posts the CQEs of that list after the
  issue or the task work handler returned: in io_submit_state_end() in
  io_uring/io_uring.c, and in the task work loops in io_uring/tw.c.

A new state, FRRS_SENDING, keeps the entry off all lists until
io_uring_cmd_done() has returned. fuse_uring_commit_fetch() rejects a
commit on an entry in FRRS_SENDING with -EINVAL. The request stays on
the processing queue, where a later valid commit finds it.

Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
---
 fs/fuse/dev_uring.c   | 22 +++++++++++++++++++---
 fs/fuse/dev_uring_i.h |  5 ++++-
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index d6d99f9ba303..b94174ae5dee 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -1295,14 +1295,19 @@ static void fuse_uring_send(struct fuse_ring_ent *ent, struct io_uring_cmd *cmd,
 	struct fuse_ring_queue *queue = ent->queue;
 
 	spin_lock(&queue->lock);
-	ent->state = FRRS_USERSPACE;
-	list_move_tail(&ent->list, &queue->ent_in_userspace);
+	ent->state = FRRS_SENDING;
+	list_del_init(&ent->list);
 	ent->cmd = NULL;
 	uring_cmd_clear_ring_ent(cmd, queue);
 	fuse_uring_add_to_pq(ent);
 	spin_unlock(&queue->lock);
 
 	io_uring_cmd_done(cmd, ret, issue_flags);
+
+	spin_lock(&queue->lock);
+	ent->state = FRRS_USERSPACE;
+	list_move_tail(&ent->list, &queue->ent_in_userspace);
+	spin_unlock(&queue->lock);
 }
 
 /* FUSE_URING_CMD_COMMIT_AND_FETCH handler */
@@ -1365,8 +1370,19 @@ static int fuse_uring_commit_fetch(struct io_uring_cmd *cmd, int issue_flags,
 		spin_unlock(&queue->lock);
 		return err;
 	}
-	list_del_init(&req->list);
 	ent = req->ring_entry;
+
+	/*
+	 * The CQE that carries this unique is posted after fuse_uring_send()
+	 * returns. Only a server that guessed the unique sees FRRS_SENDING.
+	 */
+	if (unlikely(ent->state == FRRS_SENDING)) {
+		pr_warn_ratelimited("qid=%d commit_id %llu before its fetch cmd completed\n",
+				    queue->qid, commit_id);
+		spin_unlock(&queue->lock);
+		return -EINVAL;
+	}
+	list_del_init(&req->list);
 	req->ring_entry = NULL;
 
 	err = fuse_ring_ent_set_commit(ent);
diff --git a/fs/fuse/dev_uring_i.h b/fs/fuse/dev_uring_i.h
index ae42315639e3..7152473c1ee7 100644
--- a/fs/fuse/dev_uring_i.h
+++ b/fs/fuse/dev_uring_i.h
@@ -34,7 +34,10 @@ enum fuse_ring_req_state {
 	 */
 	FRRS_FUSE_REQ_PENDING_SEND,
 
-	/* The ring entry is in or on the way to user space */
+	/* The ring entry's fetch cmd is being completed */
+	FRRS_SENDING,
+
+	/* The ring entry is in user space */
 	FRRS_USERSPACE,
 
 	/* The ring entry is in teardown */

-- 
2.55.0


