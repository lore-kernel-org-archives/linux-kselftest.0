Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341703;
	b=RpiQR4N4rs0d5W3lF6Nfhd502UN9Cz0w3corXs5SxP82h6aFG9aitoA8p1jYHOT0hu+W
	 BbNZblkBDuDTht1Pxd+Nh0pVp5e5ubJSiXglyXIlQJm0GXdzjesYkAPzljJV6Tr6+rLTe
	 0/7B/wTpI2xL32Wd8VghK2x4IN6z8tp9IbLMKqRJJ9c/+qUrEvtW2RafyKxwvC5DyYm+f
	 LlTxkbenutJ/0gJl3YeuJw/R+5coPRa5JM69ZnhAY7tgLd1E1ArCrG+agdZa9TMJCCTjo
	 S0pJtVv88gwwdOtRby9EjqUfck7zlaltJdz+c9O4Xh5Wix25uoZ/w7QNyXlvzy0LbGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
	b=AjczZJeymXE7aWcKJRRso3S30KaYFMNORs1x/23kxf7kvuQXH9QLH3OUs9Z2X5DBXW8I
	 Mlb90cTn6g+FDeZuQzK7TTZCvecsdCC0JS8yFvrJ6iwwqA/5PW+6Ni9oNO0s3xSIcIebd
	 NOywbfnuTiTzhY3rEOSp9p1iD4YO3Et8CWHi5fs6XEoX2eUGwJy/MHx0dzZzwq1oBO32r
	 LwDFfE1UPMsi4aloAmv90SWit+lR9wHH8NZg0bAVh8FGyOs3oXjoQK6Z6xotI+6sULHRI
	 6OfeGM2wA1jACGOmwxYuFgOgtEOsuKUaHcY71FyMuY6hhOEZN/K+UX+A6/iAU3EwNww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uUOun9Bj;
	arc=none smtp.remote-ip=209.85.128.100
Received: from mail-wm1-f100.google.com (mail-wm1-f100.google.com [209.85.128.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64660606A338
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 23:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64660606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uUOun9Bj
Received: by mail-wm1-f100.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so2807125e9.2
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 15:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796341702; x=1796946502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
        b=uUOun9Bj4G9/bD7YkVsKP2fixJA3j8QK+JB+Bw41sKnDwzKsJT1Qht9v9gaKgisccp
         adCDIIHdLEhO87Pg+oRLoymQq2g6JFjwtj1Qk4Am5z6lwjTqkUil9M4nlCNQhKA5GL3/
         VA+6H1+E6sSTYj8OxIhWQ1VOpvbxOTZgPMfkgmvYIE3dgvDbs+MHZkUWU/1Kh9sExoJB
         mwwQz6b2FamtrANIBcrnz9ZAyEONqN8VfZdC+g+waeJl5Sa9wx7U3LUzdRk2jg7VagFe
         NUHsodJ01Q4jD7xfKq0J9HfDUjfX02PUx674CwExIqYa7Mm+gCqy+IB8W9N3S9GVagI/
         HXrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341702; x=1796946502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cB5xF+RP5VnO62e5D0Ow7WQnCv0SOHy/NGOvOZt1sdo=;
        b=gQijC4fKjGumW2Tjtn9S3XokaLaRBkhxi0LX97lojjOaRloXogi0WjWM9CxtNiF9rI
         MdqMpcaXnZ6OmJ0MT+42B4n07ioCp/VC/LcbW23B+K94N/7/fuvhmK3G8wI1CX0RcE3i
         RgQM8pwzACgjZcD40hcfZ5zMMYy2gPmpkV5tbH46GCC9WvmScusn1M+VMbmX+5k1HtWl
         7oGGeHmCNLOypGirRsTfa/WugVGN7PVeTyGEzlbcjRTcDNOaFd+9XiCOUAH+5DszKGhM
         qMIlbPYJ8pSikkdKn5Hp554GjihKNlcaOeCJ3RKD1Pu5NAm4S64sLuODSBPmqDUJfzg5
         rnSA==
X-Forwarded-Encrypted: i=1; AL+hErHXkFwRF09JGPcbFKCCFa7LidfVfFWa7/ouKYDxPd/0C/QQEk+fAb2P+0oo4lGWQWeJUNVQMJWp87epuFOF+UE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fKZxjgoIVbxDtMgh3AT6O95jeaj0Uft5+mgs+t6GI4h0Ur79D
	hOajGbWyygp3K43zcnxWBThTRxT2469J7zloIj3X5TcC5ZyJSEw2Al0kdN5V3u50UT8Tjmymlq/
	iOqHAffQ73JRutIqlD68avmnHv4iATVyweZLM
X-Gm-Gg: AZFdTZeOB8o9c5u2xouQv/m+CPoQOxm4NHY2Zqbo6XUR2AP/ysZPzujwEX95YyJeak6
	c4C7PvvvgltmRUxPuvBfplBxaN7cEPqIff1uUatOwvIYCTIiirNfMu+DDlDF971Qz2Ii5Q2URdY
	FoKk77Ui82X5L8NdRWPIz7bo/MyIJnqRbtmho5SKNH+2TmeonxYxHzb3yZ0l+j3YMXq+SMU+rD7
	vXYqozjk0N3xf8k6/h1ZnaOkAc8Hrrx1JaWqOCJVGgWi/f7MjCU9XKVEpbk9bGJj9a93AJV3Kwu
	7OJA9bo2hlclFn+v1UGzdsn4BoV9aFwUbqW2zGwaS5r5q4GTb18BkmpZgBnW1l/W+YhpgPVkIil
	KfK6N+gKb525bqb1cv+G/hCKPqwA2f1QHA5o7Vw8=
X-Received: by 2002:a05:600c:8b71:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bbeb8f95a9mr3526545e9.32.1796341701774;
        Thu, 03 Dec 2026 15:48:21 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbea12e657sm1661775e9.11.2026.12.03.15.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:48:21 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 5C28334103F;
	Thu,  3 Dec 2026 15:48:20 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Thu,  3 Dec 2026 23:47:19 +0000
Message-ID: <20261203234720.2428689-3-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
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

Extend ipv6_mpath_select to check that, for a destination hashed to each
member of a multipath nexthop group, the reported source address belongs
to the device of the selected nexthop. Without "ipv6: Use the selected
nexthop for source address selection", the source address always comes
from the first nexthop's device and the check fails for the other
member.

Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
Changes in v2:
- New patch

 tools/testing/selftests/net/fib_nexthops.sh | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
index adbec51917eb..cdc8d53d87ac 100755
--- a/tools/testing/selftests/net/fib_nexthops.sh
+++ b/tools/testing/selftests/net/fib_nexthops.sh
@@ -387,6 +387,16 @@ get_route_dev()
 	fi
 }
 
+get_route_prefsrc()
+{
+	local pfx="$1"
+	local out
+
+	if out=$($IP -j route get "$pfx" | jq -re ".[0].prefsrc"); then
+		echo "$out"
+	fi
+}
+
 check_route_dev()
 {
 	local pfx="$1"
@@ -867,6 +877,31 @@ ipv6_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	# The source address must belong to the selected nexthop's device,
+	# not the device of the group's first nexthop.
+	local -A srcs
+	srcs=([veth1]=2001:db8:91::1 [veth3]=2001:db8:92::1)
+	rc=0
+	for dev in veth1 veth3; do
+		match=0
+		for h in {1..65535}; do
+			addr=$(printf "2001:db8:101::%x" $h)
+			if [ "$(get_route_dev "$addr")" = "$dev" ]; then
+				match=1
+				break
+			fi
+		done
+		if (( match == 0 )); then
+			echo "SKIP: Did not find a route using device $dev"
+			return $ksft_skip
+		fi
+		if ! check_output "$(get_route_prefsrc "$addr")" "${srcs[$dev]}"; then
+			rc=1
+			break
+		fi
+	done
+	log_test $rc 0 "Source address of selected multipath nexthop"
+
 	run_cmd "$IP neigh add 2001:db8:91::2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 2001:db8:92::2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 2001:db8:101::1"
-- 
2.53.0

