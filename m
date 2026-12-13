Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159036;
	b=45jI5wNKJL7Ju55YweKTxGZgcqedOG0lXIFU/uDA3pqVMG/udcThLqcAGhV+C+f2S2ks
	 lZ8Bi5QCIOUBHKfv/EcuJK8snqjYTIQ3XQ51YlySuHOmQQtMo6kKzsqLaRwLJ+OB2f7D0
	 AtRpoeL2E/ORF1/wnsLyepcVeSKG4pWcx//ttsZAmdNdigBftLurwjVE7QpaMPZH8XQ2q
	 W3RyjscuiRpOmjJZ2Q73KzmHE2VOcCx8F6o20dTMsrIQYr0hAvG8ygQEjw1XaY/+PpXcN
	 kzpnKJ9KvCUzGmgFtB2iJGoAnq6JTOWrjMir+I+JH7Z0FVm6Jdi0e0LSoSppnUnMihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ny1KoLWfngdABzaSRO6lOXdMInARs1w2YVowzN8rvYU=;
	b=t7DOV8KmP7r9NvgpYcwBzVDHHE4y5Ev7dOUxZ4Y6kvrx1xxvsDSqDTMD49TcsOxxNHGL
	 LYZ3lVqDREZB3KqzJQ1bkG7ICgDz/T1UOc6//v5Axclxu5s9Q/KFUg6uA+ZJ8SPUvg6ce
	 qk2TCipsCnzD+G+4dmDhVLwZ6HA1/JHFBsqWsRTv8FBZ42xgPajZCKfI+l3uVAjECe17A
	 Hz8jIilQ5BIp1TH+IzH6N66EMbAHBSV9B/m1N323xu+CVoiLQLBaLaSS/JHT3dVcvrqQZ
	 6AENVpxb6CbN24PRNy4LhXjNjLjTO0TyFKDtfNNzTs/onnNsHTJgfUto6d/VYnk4+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O+LYn1lN;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F42606A327
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 10:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F42606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O+LYn1lN
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so121674a12.1
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 02:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159036; x=1797763836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ny1KoLWfngdABzaSRO6lOXdMInARs1w2YVowzN8rvYU=;
        b=O+LYn1lNY65dMtUsB0naBxKEGgLa1uxCLmFPBECP0O9S729H7BivrUiDQYMweTj4DA
         qgx1cr6FZSMyhKCQ20VIlvuGKYaoEo5Kyp+v8hQifqLZ1GxnAMP/BoNoJqEEghJMKgXr
         raJXQMt1hZ3BkoR7UWwFb7sgKNOUHL20uPAbR4NkjBIMfRhrx84K1fmPO6hFdDKPQtWj
         tLpKZj06El790HW5FjApJcy3KCXuz3qCuuAq996cw1q7OcMgup0bQ1NrizaEoa5FYnmz
         1v0BImyqLDrt7CiCLKprENSyK+YBQAi6s0LahLLQ7+sWonUVaw9ubX4XrowW5vXUrm4N
         /gsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159036; x=1797763836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ny1KoLWfngdABzaSRO6lOXdMInARs1w2YVowzN8rvYU=;
        b=juhvWcTpZZdhTfS/X5xVPz+9Y8C+OuZx6KLVGq88LloPakI1ffm4yz7rkDiyxAgKD+
         xhIpdrSNwZRWRVDkv/4gaXnFtwsXWZ7lIrHbHcXnvdaEf0i7U2r5OLszTyRmy8FvUyTf
         P/O4xS5JGTB2W1KHcVm52/yYgRFaEQSLmOTab2HMwLnyC8Cf4YDf8W0Eco9/4t3hIsPW
         fdDkvO694DFP8nSzXFBGjGXJrOFIXpDM7O0on5vKyoSSTpdI6MCDzJYTs5gGOrA1IUxW
         P5zS4PS6UfWvC50Opu1E94ub8E0wWHxaFLGTzXQ2GTGlPAsmfv3bYiURXLUNaaPc7f2l
         8fLg==
X-Forwarded-Encrypted: i=1; AL+hErEiw2KKbakMhE6rtHD5FlfrhXPHzXqjQUerNn7x4SltOJXXu7B6g6OaiTv8M34+ju8BPV1K3usDWCH3HVOQ9B8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8X1QF/C5UY29U4HehUFtIXNyt2jaSvETgQc+CAN1kudTTtLBia
	pD7Ukc9J9fOwYQBcPbhAmzeMxvVwJTN/dEI1LU8yIYlgw4TGU1hS0ksX
X-Gm-Gg: AZFdTZcp3HWqkczG9KEfp8v2AShWARkQ3XIU43hJTru5CQ/uEZ+z+Mh2Xam8lOG4H/U
	9ItCH9i2s6RXR9T4fzPYKZMp9Ox3timtQWHL9C9RBIb++2ZNgYBCaqt7why6R88Th7JFJKgkJx/
	TheeMlM46oqTT4lK63g8vCyJxm0KQA+XVB0CqU7lUmPhUYIprYuw25chks//CFZhx6hk05FRdA/
	jZ61cUoVy8CRPA8yezcoCJgySuT56MZw1rPOckoXsUCllPdw0s5F7YIsPuxM7O5zdCA74Ch0gx8
	A16eQivd6O+fY+Wqw75T4bQ2rgjjP7u8emgiEwCPJg00esTbRgjC40LNDvfMGtfQ7NjqFdgZbWM
	3vfo9BTseUVc45gJ//4nSw/iTM4nuOrxt0WMHTJhHAGZiss1yBXQ4AsJZGmOaBoEGqSwgxDg11u
	Pt0dWkBMsziBnTXckF5QMLrNQ96/C9nlneBgr9ZTP904OyCpKTWPB4vSujusl6Kf+YvXPj2Ouv3
	GtDu5IOZDORfz9VUk2kmgmynkUF3jUGKW+d368G19SnJ//RSI5gI2morqJ+m2hz7h9yPyII22d8
	pastCRh3ejcEwyYbJR/w+/OdJEuly56AOUwpO+0xwG7blhfq2gQ=
X-Received: by 2002:a05:6a20:e211:b0:40a:5649:4ec5 with SMTP id adf61e73a8af0-422f4c75a8dmr2996308637.57.1797159035637;
        Sun, 13 Dec 2026 02:50:35 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc011e6sm858134a12.30.2026.12.13.02.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:50:35 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Sayali Patil <sayalip@linux.ibm.com>,
	Zi Yan <ziy@nvidia.com>,
	Song Hu <husong@kylinos.cn>,
	Li Wang <li.wang@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/mm: wait only for the signalled writers in charge_reserved_hugetlb.sh
Date: Sun, 13 Dec 2026 18:50:29 +0800
Message-ID: <20261213105029.4146866-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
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

pgrep -f matches any command line that contains "write_to_hugetlbfs",
so cleanup_hugetlb_memory() now waits forever while, say,
"less write_to_hugetlbfs.c" is running.  killall --wait only waited for
the processes it had signalled.

pgrep -f also stops matching a writer as soon as exit_mm() has cleared
its mm, before the writer has closed its files in /mnt/huge, so the
following umount can race with the exiting writer.

Take the writer pids with pidof once, signal them and poll them with
kill -0 every 0.1 seconds, like killall --wait does once a second.
killall is no longer used, so check for pidof instead.

Found and tested with the help of an AI coding assistant.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com?part=2
Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
Andrew, this fixes "selftests/mm: don't use killall --wait in
charge_reserved_hugetlb.sh" in mm-new; please fold it in, or keep it
separate if you prefer.

Tested in a QEMU x86_64 guest on mm-new 1bfff9916632e:

 - With a process whose command line contains write_to_hugetlbfs
   running, the current cleanup loop was still waiting after 10 s;
   with this patch it returns in under a second.
 - The exit_mm() window is real: polling /proc/<pid>/cmdline, all 40
   SIGINTed writers had an empty cmdline while still holding their
   files open, for up to ~230 us with 5 huge pages.  I could not turn
   it into an actual umount -EBUSY, though, even with the writer
   starved on a busy CPU.
 - charge_reserved_hugetlb.sh still passes with cgroup v1 and v2
   (84 PASS), in about 62 s as before.

 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index ca84c353e28fe..913bf02e81027 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -11,8 +11,8 @@ if [[ $(id -u) -ne 0 ]]; then
   exit $ksft_skip
 fi
 
-if ! command -v killall >/dev/null 2>&1; then
-  echo "killall not available. Skipping..."
+if ! command -v pidof >/dev/null 2>&1; then
+  echo "pidof not available. Skipping..."
   exit $ksft_skip
 fi
 
@@ -284,10 +284,11 @@ function write_hugetlbfs_and_get_usage() {
 function cleanup_hugetlb_memory() {
   set +e
   local cgroup
-  if [[ "$(pgrep -f write_to_hugetlbfs)" != "" ]]; then
+  local pids=$(pidof write_to_hugetlbfs)
+  if [[ "$pids" != "" ]]; then
     echo killing write_to_hugetlbfs
-    killall -2 write_to_hugetlbfs
-    while pgrep -f write_to_hugetlbfs > /dev/null; do
+    kill -2 $pids
+    while kill -0 $pids 2> /dev/null; do
       sleep 0.1
     done
     for cgroup in "$@"; do
-- 
2.56.1

