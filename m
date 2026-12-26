Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261118;
	b=b5hsGdRyZnWOyZHcdrWxzZmX3KgEdtd2KyGMxdRlEe8cBphQILFn3mrIUIzbYiU1OwhZ
	 RSPR5dh0ZkeVQxxpM11XBiLoXfP/1ZpkSJ92I5KAc3xq+aY8iiKyj+wcm3MdbKjXrPDM7
	 76UDflzSGTAa5/7ZJS7/WSkthHmpZDK7VBkMXtq+WPJlbvNtWmmZJulD+ES9ccWcgd5f9
	 0p+ACgGCuFaCBbS8cBX4M+K/xrI56AfbiVuy5MpLszefDJd9g+pqeHEOV0wHpEa+iZzXT
	 pAUp/6Bvzhv4150JVi7jyRZESp7Q55bXWjXGvfTdT+S6hQlPj52H7K6Ls8RRMTJIUvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ejt+hQBDQdKxI/9Txmjs7ePvgZVq2IL+U49ss6GfjNI=;
	b=wHtFzfcOgpxBW+MXRCwlG13hw/w3MateLxobcvxhonrsSC1ko75hK2HHg8o+EACZpvb+
	 eaVIgrQ0VvphfTWKLI4TGGbFXKlq7R+qfgkrKaRcvDl/VV7ehFlNbxd6deiCjY/a7u/Au
	 ca9UQmgJeACdBBpN4lX815PAF+laPRVs5+X1DepGPrGkacmfut1H1qMAUTBFOjheZUaL/
	 /Ww3rnn3nOVsNszKZxNrPvkcLnkEjORhMkFPcQQQJH/CCd2foqXVNuJcgcdP5KfxRXhGn
	 01+6cZIrjx8tGKynGPq43GqqvrE1J/zUk9ih3KwvivcqT43ZMDUgEb9TnUDmy8yxdAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw1enGWs;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DD0606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 04:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34DD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw1enGWs
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso6361370eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 20:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261117; x=1798865917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ejt+hQBDQdKxI/9Txmjs7ePvgZVq2IL+U49ss6GfjNI=;
        b=hw1enGWsAwFURD+gYEO+CxQw1aIifhE7bGynJmLNba9bB1o+HoHe3ScBXB3yqLqsyA
         aGxvOYpK9ymoQzx7+7idPbqFT1WdLO6RlYhk2L7yu6ay0Sl4ey3OZasHYr+fQMPGAh9e
         MjgeL0VNkBWPckQBSbxTD6B4aiGpB9AP/COJSwGQzKXP62klhMG9JS1HOoZzo7tMddql
         Ww1ZooSQayyrtlNsKXtkv3JItwXs1YeS+gqGBSwRG5RrKtVZXibygBzUbcnFVhRftMB0
         IN5ueWY+uQn9+glonjpghmrZ4O7OANxS4p+d43UXD1DdcupWQ8RI8WZkfpFbN1PpyxxV
         pcFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261117; x=1798865917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ejt+hQBDQdKxI/9Txmjs7ePvgZVq2IL+U49ss6GfjNI=;
        b=nSEDRVdZ43qp6C5pJ1qdT+aVFspExpQIQRVfZuau2SEotMgUwQSa6w1Zl/zWVKJJrB
         6QDN8UyDds7PZDT7R0WYhisVab8dIelaqPwlOcQG/KWbAHRXUFws9yCZ5Xo7kD9/+ejh
         ZUjvJYGFh0nD24fdn8ykrc40OQZObETtP9VRlBRn/2AqwKT7lH+sRuodWzYrxV32k65h
         06QP0YsLdu+Eljk6ClYCFhX9xhtFy65/ERgDC6KxotRoLbumkyDvFLv36KhEKzKxTHIV
         sbhdYQUTh128o1bIxQ0zQaw9cJCAE8rnlV7GKhQGjq/pJcWcz/UQF/v4r5Mr0O5uUz5Y
         CJcA==
X-Forwarded-Encrypted: i=1; AL+hErG6In04JW89kCMQQoSsQ1X0p7n8ZJNzSW2jLEARYgpHXZ2SnCj/gyUjubJkSZc2KzfjhhhNwI3zOHmG+WhiPJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiUY6slFaznm8i1GOStlga3b9YSlIRB3w6oY2ZrRrWp/wXaA+r
	A0YMpt19zW15+PNrw3F6MLgv0hoAC6+elH02UsGd82gvTz10DXBfeJEc
X-Gm-Gg: AZFdTZc0Phf5cE3w5JfettLxC8tJ3U/lfnPrz+lnnOEGFcICfgjr1YbuzchwheMlFas
	BSbFOs3WhbwTQsxXBF6QgWmLvifE/kmDZfrBmR9ZL+m/V9A1/mTQ5OCJcFLelLvP1hDTorzX5KX
	ySV2Tk6R97xjZbCVbOr4mWzEtYhNbEA2pQTBtB5cBT4PvJSR5E3WOeI73jTKL260X7M7MM6iXtt
	wwout0G41RGMQ4Z2WeV+GBNw1UFVrflOy0OUHc0HIOCBQFPdgSzp+iX3F/a+6jgDka0N+YGAVdc
	cPqfl1sNW5bL3XRf3qvKGvx+n/odT7Iss0K5T2iJ/3ItEMM2mC3MIrrlpsg5SeAF4gY4vAR9yEp
	fGRwFOfPoKGlSsYEqjceeTUbR90UqoP+eCbHx54VkQ5WAZn8BLZ/5/8YUT2VGCeez/JgelwPQNp
	fOb3eDXIiSp+2Mk20T1Cbq0PnSR8/DCP0VWnTZYYHZ/+0pPlJcdNy7Y7PpFAEDAA8Nkrxe08KkW
	8rrPTr4hVeLStXVJ44OeBPRdw1BSYSClCeGSLvj1qaEXvcXydhU+c2kN6VR4zP75TAAEXgwy70k
	dLYLEIwaJfB6MYUOGuROfRUSXBvl/A0tSpVzC+e8vsxmhHS1dtPP7DhgTdNJz2Ai/RALVyTWpof
	HYtOjbN8LXpHV
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38b27837dc3mr21538408eec.27.1798261117094;
        Fri, 25 Dec 2026 20:58:37 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm30122715eec.28.2026.12.25.20.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:58:36 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Cc: brauner@kernel.org,
	shao.mingyin@zte.com.cn,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] selftests/empty_mntns: Test listmount() and statmount() from outside
Date: Sat, 26 Dec 2026 04:58:33 +0000
Message-ID: <20261226045833.128049-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The listmount() and statmount() tests in empty_mntns_test.c query the
caller's own mount namespace. In that case grab_requested_root() uses
the caller's root directly. For a foreign namespace it has to find the
root even when no mount covers it.

Pin an empty mount namespace with a namespace fd, then unshare again.
Check that listmount() returns just the original root and statmount()
reports the same mount and namespace IDs. Both queries failed with
ENOENT before commit dab56031dece ("mount: fix statmount() and
listmount() on empty mount namespaces").

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
All 18 empty_mntns_test cases passed under x86-64 QEMU on mainline
(19ccdec18fd3) and linux-next (742bc5bf1c12). The new test also passed
as uid 1000 on both kernels.

With only dab56031dece reverted on mainline, the same binary passed
the 17 existing tests. In foreign_root, both listmount() and statmount()
failed with ENOENT as root and as uid 1000.

 .../empty_mntns/empty_mntns_test.c            | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/filesystems/empty_mntns/empty_mntns_test.c b/tools/testing/selftests/filesystems/empty_mntns/empty_mntns_test.c
index 1e59e0434..2825cbb67 100644
--- a/tools/testing/selftests/filesystems/empty_mntns/empty_mntns_test.c
+++ b/tools/testing/selftests/filesystems/empty_mntns/empty_mntns_test.c
@@ -8,10 +8,12 @@
 #define _GNU_SOURCE
 #include <fcntl.h>
 #include <linux/mount.h>
+#include <linux/nsfs.h>
 #include <linux/stat.h>
 #include <sched.h>
 #include <stdio.h>
 #include <string.h>
+#include <sys/ioctl.h>
 #include <sys/mount.h>
 #include <sys/stat.h>
 #include <sys/types.h>
@@ -455,6 +457,45 @@ TEST_F(empty_mntns, listmount_single_entry)
 	ASSERT_EQ(wait_for_pid(pid), 0);
 }
 
+/* A foreign namespace may have no mount covering its root. */
+TEST_F(empty_mntns, foreign_root)
+{
+	uint64_t mask = STATMOUNT_MNT_BASIC | STATMOUNT_MNT_NS_ID;
+	uint64_t root_id, ns_id, list[2];
+	struct statmount sm;
+	int procfd, nsfd;
+	ssize_t nr;
+
+	ASSERT_EQ(enter_userns(), 0);
+	procfd = open("/proc/self/ns", O_PATH | O_DIRECTORY);
+	ASSERT_GE(procfd, 0);
+	ASSERT_EQ(unshare(UNSHARE_EMPTY_MNTNS), 0);
+	root_id = get_unique_mnt_id("/");
+	ASSERT_NE(root_id, 0);
+
+	/* Pin the empty namespace while switching to another one. */
+	nsfd = openat(procfd, "mnt", O_RDONLY);
+	close(procfd);
+	ASSERT_GE(nsfd, 0);
+	ASSERT_EQ(ioctl(nsfd, NS_GET_MNTNS_ID, &ns_id), 0);
+	ASSERT_NE(ns_id, 0);
+	ASSERT_EQ(unshare(UNSHARE_EMPTY_MNTNS), 0);
+
+	nr = listmount(LSMT_ROOT, ns_id, 0, list, 2, 0);
+	EXPECT_EQ(nr, 1) {
+		if (nr < 0)
+			TH_LOG("listmount: %m");
+	}
+	if (nr == 1)
+		EXPECT_EQ(list[0], root_id);
+	ASSERT_EQ(statmount(root_id, ns_id, 0, mask, &sm, sizeof(sm), 0), 0)
+		TH_LOG("statmount: %m");
+	EXPECT_EQ(sm.mask & mask, mask);
+	EXPECT_EQ(sm.mnt_id, root_id);
+	EXPECT_EQ(sm.mnt_ns_id, ns_id);
+	close(nsfd);
+}
+
 /*
  * Mount tmpfs over nullfs root to build a writable filesystem from scratch.
  * This exercises the intended usage pattern: create an empty mount namespace
-- 
2.47.3

