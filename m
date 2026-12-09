Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841410;
	b=DQlIf5+8ADb6tLz3UfxKALZo+UPUuKAq/r0yBP2f7I348o9/RjGWtSYB5kPcW0VouWwy
	 CDRSZMuR74kRBvLfwpRSC/4yEfX3sXYQAK8bS9wOxl/2anhWaQO3eagdDZ297VLDagzIr
	 BUM0sJoulb0eEE+ew7yLg9nYYMnLNviU3kfQNnTXTulEm57AQAWp2Rz9Dg+pMw5pDw/UZ
	 H4KZKDhio7CwaRrwUYWy60DyY4UvZdXZr2k0/SjBtlxVkPJPLGx9VLA+0iU10hFbFDhAh
	 WlfJfKI5RcVob1+aFC4e2rMGTdo6k5R3GI7pIE07m84ZN5BL3i9m1lVCH6n2NS3S06Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1pjBsz8ZANK5/7z+l0bWzD6OnHsplqe1VdGmtxCLIZw=;
	b=yAVYdV6LaXWY+JwPuL8bUjRcu/J/gzc4mmVnGvCI3+hjXyV5NQq8gJY/TzAvtw5XO6NG
	 WORssn294IH4TBwS13hqm9TASNq5Skn+6hl/tDROnGvzTCuWqtsSHlVQqCv60lgI7NAM0
	 xppb8uImIOXRqjaYLXZ/xc3IN88qZKgxC9u9R4PyEJnWNWo41RI28Pjk5FEQbBzsqykX7
	 rA9iLKBgoixLIN5kplgTkdbc9BbB+y12NKbR/pQtfZrgEqGUBol7B5mo8fInpAJwO1z3x
	 D8DcNHO7Dfr2TCU0jWgnb+DJabMx0nXxxiuIzIDFq3KUgCrBMT9+HXvnqmt/Ij3oksg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHrfoFrN;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB207606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 18:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB207606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHrfoFrN
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so2190694c88.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 10:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841409; x=1797446209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pjBsz8ZANK5/7z+l0bWzD6OnHsplqe1VdGmtxCLIZw=;
        b=EHrfoFrN2PA39/dlUapdrA2y+KtFgvgzupeoZShJGICT1eBi5XM4ZvBaWqAr9eG18L
         NVirgERoEZPkNHpDUvhMmvbeG7AiesPBj5r+vB4wK6D1b1ZsEjtStb33s0tRBZkyO2wh
         PSg6/VL6VkmnKWzxXDi6AeOs6rET43/C/Ur2lubrXkS0uxAXAz2uhHxTdIgwU68M4IiR
         Pgeovq0l4BAns2Rf3xYFdbwblpLFJHtrVzj5kiw+Yc3sR42xzqA7y87ssiJx0nSPUC3e
         Gqj5z+TiAhPSI14ffzN6KrWU6vWWpf3ttSD5O67a8IAELiVZPBMlTyFngeiWQXbCm3Tp
         S8RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841409; x=1797446209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pjBsz8ZANK5/7z+l0bWzD6OnHsplqe1VdGmtxCLIZw=;
        b=geJmVb/D6zKOCgNmkH73nFWmzvH8lKRjsuF6e37dJkPd1tPwANDS5EekagBGTslDNi
         B3NQ42F9aZxoEtQEgEzF6WOaaJb+DQY1Kxc+Bt9IlmeAMlVL1ruqUQOBisI94c1QCBZp
         i8G7qgDqmH3EVYXjd3Uv0EMZPBquf3usaMoyGjuRTbXHttFw0VnlXbHgk+OBM0CqK4cY
         3p73V14mB4a7CEx5qzTE+vAiUX9GLUy4mhuP4TC6z8ZH9hwBo9BzT1fdXeImbc7vVlwz
         2F7d/pe+N5Gs3Tww582XDjECA0OZO9PHc8EZQpiksOTvtnxuNbQkQ8A73Vc4sNVVRiae
         +HgA==
X-Gm-Message-State: APuU4Z8WrhsuDL0wjai3lqUSlWc/IWgbkUimd+yapOfxQjixy6bGd0DG
	wMu3cwZbNRSMpvENjeo0kwe0NDSYFxm36hASBHxoQ9QwzZJIZQzgHY53
X-Gm-Gg: AZFdTZe7f5djHfOKxKQv3NsAFcy/X7OhhwOPX+7+dVEypz3hm2Y2qr+GBSxCvVLv9j8
	kdBjRmyMWN+bMBoaZjOXCUqBPVQaSh1oUM2Tlb9/z3cgKBX2vuzTUNer3hqeVSU/8NFCHGHPpqM
	mbnwv2I8EEStOn9SyYQ1AZ/xzC5iGm5UZLR6pesjktjITs4XQhqz+UsZJorNuvPISytC9l2ztMa
	Dgkb3nwWBMX8gUQHyYkPOWI68aY+If3YVxg5c0rkv10C2JorGMefDh10cDUCSz3dg9nDa9/+XfV
	980OTnjJFZqTAPd7A0DaazxXMkjff7We1aEvTi2KqWKMXwAdqukDOz1GmsP2cFKuJrfdMKNyycI
	zWYLP9YmQ0t2GwOImlKlkCAyg38HsbFAM7KJokJjsMEB48lyG3fTddcZEx5qvygapxlky5/QWPK
	5lMK9vW//GB7TZ6kGi/KmhUdcvazljcoS+GLv5c8GYkxwIKj+7f++y/15AFjRf0C4p5rWxuRPDb
	JuKMMiY438K+gGC4RYZxI/7U6jO0aYJszpiS2d27wNeo/2RWlxQlxKkN92TshYUWsSiEenbgwVj
	yLU8NfXAC+NF0HW1MVX3HZhOTLEMySMNBASwyDgq5W6zGNf2mzr7xwIDLsefYzfmYwS92yi9zVZ
	daqlEAMTmbg==
X-Received: by 2002:a05:701a:ccc9:10b0:1b5:c1c7:6a41 with SMTP id a92af1059eb24-1b5fe85d29bmr2816944c88.23.1796841408793;
        Wed, 09 Dec 2026 10:36:48 -0800 (PST)
Received: from mariano-dell.taild6b28d.ts.net ([190.246.206.79])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm12624064c88.10.2026.12.09.10.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:36:48 -0800 (PST)
Sender: Mariano Baragiola <mariano.ignacio.baragiola@gmail.com>
From: Mariano Baragiola <mbaragiola@linux.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net v2] selftests: net: hsr: reject duplicate ping replies
Date: Wed,  9 Dec 2026 15:36:44 -0300
Message-ID: <20261209183644.2085488-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <CAEEjyQDMPn9F5sWsGYWPaOkE42vZ7VhVVfUjquRRC4J9XZEE0Q@mail.gmail.com>
References: <CAEEjyQDMPn9F5sWsGYWPaOkE42vZ7VhVVfUjquRRC4J9XZEE0Q@mail.gmail.com>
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

The output normalizer in do_ping_long() discards ping's duplicate
counter. A summary with ten replies, one or more duplicates, and no
loss can therefore pass even though the test says that it rejects
duplicates.

Gemini 4 Neon in Antigravity CLI found the bug during code review.
Confirm it with a live veth pair and netem, without changing the kernel:

  ip netns add a; ip netns add b
  trap 'ip netns del a; ip netns del b' EXIT
  ip link add va netns a type veth peer name vb netns b
  ip -n a addr add 192.0.2.1/24 dev va
  ip -n b addr add 192.0.2.2/24 dev vb
  ip -n a link set va up; ip -n b link set vb up
  ip netns exec b tc qdisc add dev vb root netem duplicate 100%
  cd tools/testing/selftests/net/hsr; source ./hsr_common.sh
  do_ping_long a 192.0.2.2

iputils reported 10 received replies and 9 duplicates. The unpatched
helper returned success. Reject a positive duplicate counter separately
for both iputils and BusyBox formats. Keep the existing normalizer for
other ping summary differences, and include one more field so an
explicit zero duplicate count remains valid.

The same live reproducer failed as expected after the change. A clean
veth run passed. Live BusyBox duplicate and clean cases behaved as
expected. Eighteen format fixtures passed. hsr_ping.sh, prp_ping.sh, and
hsr_redbox.sh passed against the host kernel; hsr_prp_redbox.sh skipped
because that kernel lacks PRP RedBox interlink support.

Fixes: 40b90bf60ce1 ("test: hsr: Extract version agnostic information from ping command output")
Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
---
Changes in v2:
- Rebase onto the current net tree.
- Resend without transport line wrapping; no code changes.

 tools/testing/selftests/net/hsr/hsr_common.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
index 1dc882ac1c7..9c94597b0ac 100644
--- a/tools/testing/selftests/net/hsr/hsr_common.sh
+++ b/tools/testing/selftests/net/hsr/hsr_common.sh
@@ -50,9 +50,10 @@ do_ping_long()
 		return 1
 	fi
 
-	VAL="$(echo $OUT | cut -d' ' -f1-8)"
+	VAL="$(echo $OUT | cut -d' ' -f1-9)"
 	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
-	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
+	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
+	   [[ "${OUT}" =~ [[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?, ]]
 	then
 		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
 		echo "Expect to send and receive 10 packets and no duplicates."
-- 
2.52.1

