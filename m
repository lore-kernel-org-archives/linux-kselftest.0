Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053225;
	b=2LbO3RsRSXPCwk/baEucsL9EjqiYPEjFMSSGD6mgwkIEqkg86iCbTM6u6pW/8fBONViu
	 BrJdffaSCkCGeyw9OcYe5H44CTF7k7ke1tRqUw2Jw3CN8KWg0JihasVNKW9zjYc22tq9T
	 08hpr+K9DXQgiMdQns6WFZz5UgmfB4LZSvmJ/Tc7WvjYn+NontLAg043DtsCd9Tz6qsqz
	 XXzFRSYeSVaWBPVgSJ+OLeyqBTc6jyTb8FPTCoIePkM72tZ0yFYIv/zq2UtHbR7LJ1JSO
	 uZ7jYZMPnsn6Qk8Crfe7vNuUanflS6K7xqk8w09TPjGG2h/NVjvFSibKidd7vj4oi0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053225;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ:X-Apple-Category-Label;
	bh=+KGEa+h1LjMFEA9ceFB7SZB3fLpb3zurmtopP8sp5N4=;
	b=SXgekWGDSuqmcZnCaETySLGou+htaWFTEO0GUIya7L4AB78mSxLW/ACGepknE+L38kI5
	 90fzy8qWuJrZT3C7np+JCbjmikc4qJernrFSS1SXKW3kSD2JutFA8tS8HnVOQTBTgT8Eb
	 HePjJcl9YpRJ+aSCeRLLvm7VY9H8/wWIMK4sH2XrPoCW6KZEPkQ6cGnLzFNAMLRWypbGl
	 MZcPi/q4vvRifgAyJgr7lzMNEX1nAMK9A5J5mNn5+KCEE/O0q/6JN5DCJZpSiXD8ZfaMA
	 bJDSfOSdbJSbBSBFQFdE0kwiGi/As91/xfTtb0NUO3nzQLxNUkmpJUAfa46abL64tyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=BwG0f+e8;
	arc=none smtp.remote-ip=57.103.64.171
Received: from outbound.pv.icloud.com (pv-2002l-snip4-11.eps.apple.com [57.103.64.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61791606A325
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 05:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61791606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=BwG0f+e8
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-9 (Postfix) with ESMTPS id 4EAB01800122;
	Sat, 12 Dec 2026 05:27:02 +0000 (UTC)
X-ICL-RepId: 01a268b8-0d9d-7ff3-90b8-50a98ce55228
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797053223; x=1828589223; bh=+KGEa+h1LjMFEA9ceFB7SZB3fLpb3zurmtopP8sp5N4=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=BwG0f+e8JoVuGWzfp7D+aUPW58F/+zrJ5WZJ53gx2Be6RZ0H3u2+G4BPj1lEy5psB58thnqaqHg1mhAVeVQLex2eOKizx5qOtGGrR9J2Ir5/PqD/iA9ikrSiofZfJgB75aryUySIGmAd6mdXn8VF0+aGKxHbnk1NGVtV0q5auwZ8qX3cs7ldYJM0sYL6xhOyY9vzRUja/+6PF8orfoLJ9ibrSNIGvfjY3ncgLXoNWk1tPR8JDKsxknKPUCpCWthlr62O3ywQxFBaIp1XB6IN/05zezP4OtDW7UzExRW3sJ7elmOm/1H9L4KHrcpr1vDrlwX9gobyyWrtBLWDm+F5cA==
Received: from 260522-nscell (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-9 (Postfix) with ESMTPSA id 2D8B818000B4;
	Sat, 12 Dec 2026 05:26:58 +0000 (UTC)
From: Wenmeng Luo <lwmacct@icloud.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Tycho Andersen <tycho@tycho.pizza>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wenmeng Luo <lwmacct@icloud.com>
Subject: [PATCH 0/2] seccomp: avoid spurious EPOLLERR in seccomp_notify_poll()
Date: Sat, 12 Dec 2026 13:26:52 +0800
Message-ID: <20261212052654.422921-1-lwmacct@icloud.com>
X-Mailer: git-send-email 2.53.0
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
X-Authority-Info-Out: v=2.4 cv=PdBqFShd c=1 sm=1 tr=0 ts=6b1cdb26
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=3AWeltsKVFsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22
 a=wr3UKCLlmGLio-K0T5Oz:22 a=09tNB-L9GNuHU7zs6KgA:9
X-Proofpoint-GUID: xY9qtQI1V6mt8kdqPt-Y-g7jp_vhIoR4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX1MHNY5i6ZTY/
 8o1T18tQxdXrAX9kif5A57X+HPck6XGRtXA1qxqerOri3vmjp5yTVDqRqHgTGamgrPDPDiR4Gqm
 whFR7BBRDKsGKsPsPbS8Khu+PDFNhk1S1OVUfC9l9u8uVgAhWKz0f0E75R99DTLbzDMQYPMDiMA
 RhVzym3B5WhCdaONSCzBSz71Jl1/sFeD/MKtIoO5yjKDgVDHCm0yVBxOpCq5RrpQ9yGKuWifWHd
 asNZ2l12L076HwmQmkVfFcCPnTiBotM0xO0Rq2Y5/nmg0TER+jw7NA5SdGnUpWXpBu/zbdaxi3P
 Zb5OPRu4ure3kvIiY/JILrvyQp7hUjRQjv3hEH1fmqidiU9FH2cRgNGn2BQio8=
X-Proofpoint-ORIG-GUID: xY9qtQI1V6mt8kdqPt-Y-g7jp_vhIoR4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfXwCsuoab0U92P
 OoN3zUzSHYH8GFRzimEsAL4NSy4oy8ZqiBdDWOfy1Qfh23qL8O4DRXtBJUM/NG37fM/CVhJeASo
 wZtQZ10pL6+1HHxopvNKrC7vhSf6Gp4=
X-JNJ: AAAAAAABDbc/M0FifZGAw09qHiNU3ieZT3M79V4M+m6tAItpV5GipfFziWAmSuMwWs1LYi
 7VtLxA0b2R4hZvxBJ5/e25j9Ra0O8iploms/roqnX3Lrt0mAoF4NfygGsnD0fHRoOz1/aQ
 QJy/wrrh7pvsp2gTgWnCCDAV8ki1ELYJJgCcrYX7CrAUdd2+Z+K0GGzKNIRcYSimm2FkbH
 DFI6h/llFeJWOCK5tkwteUyGigxIv24Cy04RxmX1N6cwtZJdvHl5p9GKgtTC1WrBzuPbFY
 nJD6sbSffS10dIgyYkleU68LvTzoT6qOR4eowKhfpxWItW/BXhT2/E41zhSd77rjjyRjgc
 AHiG3UP6SsDCWB1IllQFc5OkkhlOA7aaAaIK3+hfuFm19ogzYth/5Fdz31Y+rhyig488Z2
 ewQUEBPVdHdqpGNx6xaaEpfGzsNVRCCmp7hQJc/pGXqedIhnSXj7FiMnzJ+mni9K/HtBHe
 HgRiT5QpqpWoOKm+Eg3nz4+a82yKP6sSvuDyDD2MH6W8dVMo8L45quu2HnHhAQYGvTEQNx
 n88aV0oJaiGOjgEWOn3f2ME8LGxOZl/M6RmPIaVUGY29FbHtj+hk4EL12vujG2Ua7vw7Iv
 /56mt6AAi99PX8TdA7UY8nPcRu6gE19OBJd2UUO+0Z+O6REUUmc/DmKrGl2kWI9uLJwDKh
 YwqnM2lLgFM3ZBvH9z5yf/ZyPdNUjBOpOOauzhyIdtiQnCfreuk7aFMdvxfqEckdpLiW1o
 Ei4ubFywqhgrNZ4D7DOhlEfaVpBS6rM0UeQHYmTwDZjq2nCPcGiHeQrbLt+nntbfcgEJrB
 fMIHfRq0YH6MiATkLcbzjfz6NjZBnF6NrWEooJouf0i6n1+0ziM498ELhhttdZgZ9NwR0I
 ehy3M58wF7eyfQT0JHruJ5xy1yf3/ZojM8W2pLw/Go9jgh9Cvy5Dgw55D588L1/AGn7tZ/
 +UKTNdhpjXiyCGX8SkAMsnAWHodAM+jjzDgxPQJHqYQ3Y7gMtuqdmy4o07mwKTnnG4gRqO
 q5Xju7+PjS4Ck0lzi4UAqZj14mMaeQDgOl9NwGIZgEUqVOdIYUu/Nt86ygLTpaCsvBFnQk
 kQMDG/tahoEFrb4JsFYm+OVVTPRhFHBuoGWtjbLhiUCydHbY/o7OOMbDR9BsWrIRAaCU/E
 m3VGHkq107S0PU0Iz7QgbAJ10X+a9e6A9A0doIGiOMBMP4M026bCHPdFvszj2HdoZptI36
 4WYFPBFW//p3XoS+U9xH4+j06/EoEiifQHwhN66bRZecbUqnLviN5qsTs6SuNQMWDB2XBE
 F6cCJOSGOZQ3vpkG1kBLsZYhmTEYK/i99BvdvwXe0JnlSLefXXZQKYYfWdWccc
X-Apple-Category-Label: MTgxOTY5MzM5MTE6JGNhdGVnb3J5JF9QZXJzb25hbCw=

This series fixes a bug in seccomp_notify_poll() where a signal
interrupting mutex_lock_interruptible(&filter->notify_lock) causes
->poll() to return EPOLLERR on a healthy seccomp user notification
listener file descriptor, and adds a kselftest regression test.

In real-world Go-based container supervisors (which receive frequent
SIGURG asynchronous preemption signals and SIGCHLD), concurrent
notification traffic under filter->notify_lock contention triggers
spurious POLLERR on poll(2) / epoll_wait(2). Supervisors that treat
POLLERR as a fatal listener error close the notify fd, leaving all
traced processes permanently failing trapped syscalls with -ENOSYS.

Patch 1 switches seccomp_notify_poll() from mutex_lock_interruptible()
to mutex_lock(), matching other core ->poll() implementations
(perf_poll(), ep_eventpoll_poll()) and preserving exact readiness
reporting for poll(2), epoll(7), select(2), and io_uring.

Patch 2 adds a user_notification_poll_signal test to seccomp_bpf.c.

Verification (arm64 4-vCPU QEMU on kees/linux.git for-next/seccomp,
e32008340585):
- Before patch 1: user_notification_poll_signal fails reliably with
  spurious POLLERR (reproduced in <0.2s).
- After patch 1: user_notification_poll_signal passes cleanly alongside
  user_notification_{basic,signal,filter_empty}, while poll(2) still
  returns -EINTR on pending signals when no events are ready.

Wenmeng Luo (2):
  seccomp: do not return EPOLLERR when seccomp_notify_poll() is
    interrupted
  selftests/seccomp: test that poll() does not return spurious POLLERR
    on signal

 kernel/seccomp.c                              |   3 +-
 tools/testing/selftests/seccomp/seccomp_bpf.c | 192 ++++++++++++++++++
 2 files changed, 193 insertions(+), 2 deletions(-)


base-commit: e32008340585a12783045c4426fbb963cfa11b7e
-- 
2.53.0

