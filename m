Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891960;
	b=ZY3FYB1yTUKLl2GLtN7QAzMLqHXC/Lr6zSnfiV5G+7hjgxLtKJk3hJLTZopSGqfmEZYL
	 7IQUJKej2T8T+aM/e8B0NzDTFgSX8tWkbyevMbebgTRF4D/83w5JEfGvkkXyMijvoE89l
	 oLoRfwCvnyyCTn0ufFcZUK++kTD2/Bco/lsf3jchZSxn+plsoSvV/VDudWzfZvfM64P19
	 Anxu5hbn3kvgWU8l8sXjbbHhY3MH5iep9cEE1Ce133vteZ1tDrgIrJFapilfTXMtOubFS
	 FhXBWS8/Eo58n+0vXUKwMg95AXs3FWbJi8Ck17+99kISj7B2Aek415ojTyDkBG82vwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y6f/Q4AkevWpAjFJVNEFbeQk1FxV5hiUqwlahFb6kfg=;
	b=NMoqqIq11CbQwMeClr5g4EUlfzboTOCd/RBtLtpnY+cztfl7fXGhQi4+rm50RraAyjax
	 4o9t+eZsurcfWTjVfrgPJpW6xzPx1ZkoOi5p1ST4PggOw2ADkiDeRwLGIUaYpc0O6jlpr
	 Ewp672qHRfGxFJWAWkOJr3iokiVxzZBaMAiDRiguJfHBvFtYWqVLNW8NVUV5t9sp3GjsW
	 629eGTKUd4hVeJduC6THy15DDM9FHEVhQNs8HSFrUt02IX5gEpZSc919u+Fo33Kb1/OyC
	 3Uw+6Hl/Feoi/A9NHWX29PsKXQ3EZ6iz1otsOQPP3ee8meKJdJ5u4rbd5ajfFo6/JEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oR+V5tB7;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19D6606A680
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 22:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A19D6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oR+V5tB7
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38af265f23cso60346eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 14:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891959; x=1798496759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6f/Q4AkevWpAjFJVNEFbeQk1FxV5hiUqwlahFb6kfg=;
        b=oR+V5tB7+XR8riiHgWUKjRIwQmt6i4XjwYmfc5qBSmcYfWGH6UKsnYRC09Yw6LnSAI
         qGVhDN85Srbu5f9zUrrzpsFm675dxKEUB7D8PT1hntuGqOPbl+sxfm3MCLuQonfX30B5
         ZAmrePi5au2ujytnUWc6TzedEYxXS1MHT2gmcYv5ib7P0UovO8uxxHms8eJ7RSmanhD0
         NPG4UGyF8ynAYDWuqV5db7gvl7Zy3c/1q25UiNJ7mRYpuDy2rzfGucA6fUPGcsEQg0H4
         OGefFmWBz0wsPo2fgEojcgmIRW3In8/JeMelub6EJRLYnV8ttakvW5EGh8Sca58Mqn5p
         fjYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891959; x=1798496759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y6f/Q4AkevWpAjFJVNEFbeQk1FxV5hiUqwlahFb6kfg=;
        b=TVZub6uUF72Pu7MNYRkQFHAdcDdgaGGCpHyGHD3pQCiI8LlJUdueljH/iNTnh64F8A
         agvsvvQ7Nqoj/B3ONxOCWxvQFl47IHeHbxwwlwe7EdMK9Ioc2jaI09JXZ+kUbofl5ist
         yJazPkQ3NLXP2Vv0NyI5cIE7ABEVeB0sL+GT7YRRUQS18jYizgvtIQc6ojSGoctMEVqv
         wB9qZtlFED+vnJLHEbh8RYJ26KT9s+sEz6fukqvfOJj0MYHCknRdVVf7ZOI2G3iY6929
         YVTn4j0mAMPST/JdEygKQzii5RE8r0w1qpPSWGVb5xETLHYorHeeuvbrOA/v8eOvKdHe
         68oQ==
X-Forwarded-Encrypted: i=1; AL+hErGl7PcFqFvHZAIdIAcf0TqTfHkgs7pe9evdJjdOf0pV6xLP7XQ81csGktmRmZOn4u8dTTxAztddT5yNHsHLVK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEbz/sjpKVKcsZ198+gsWgrLpyDrt4EOnIEzTpiWY+VSN0IiPy
	eJkHShRoTTN5v2mLTU57rD1gAho+2BbhQv0LV3j4VW3oHlhVPsdSqfOw
X-Gm-Gg: AZFdTZet0T70Z63S/pJelsQl5SOzA9uH+un+v2GjKppL0W5StAB6fLYOSeHC6P3dV1w
	ZqVhCKGxyEbLccBF8loy/Zg86+w6892uJ6I3yTSvQMYgxi/X3wqYlm2ry1xgpJHKheg6oeWZh8S
	3W8nW0J3KqtgvoNdiz34Wx1yPN0Azfk5d6Fj3VEF37nq6qQ6eWzK/nx7SsziG3oaisFYB5HFZIJ
	jBx2gf37KZbLjJgst7sVlLjatFR5nxaZJT+g9W8p+lCtoGWKtzPkZV1O1JOn5SnPPHQA2HgBfwz
	Ya/mDoGTjA/KMe7YEt+TV/0uCKGwCb8xpqwR3wPBIUtNioRSQ60CJmf4thvAcRvycOZq97+ZEJE
	ZIeEiJ9gKgGONxXD1B8Gx370HejmHnsjALpNbP37mAwLhxvpGkxiXAKZr93rJuacfkPBJMcdCZw
	spRbxN+l2sNnZnj2Al4vKO5ZL3lJpBWiZoOEFVD/iv4/njmcf5esmTUCklXQu3qQbV7hxl/1tCw
	S1GM5PBylf/LO+H7Le+BPPvR8Yohx4YfyE/kRrK205RQt7IAAbpqKtmVS5NjtWyNUa8CTK2SFmp
	vO3kQHmlxMBRsPmuDEqHMyGqx63jVgD1AKBGZhfI+9VDaKebfTUlzRWYv+/9k2c1z6/xtJNzuWI
	06t1fmAtkwXPzWIYmJTSVVvhhfM4JovdoJoDQG+3hRRdMle3XMQm5x8AeDwZdQ4m45g==
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr12441326eec.5.1797891958651;
        Mon, 21 Dec 2026 14:25:58 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:54e1:5940:431c:d33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm29120516eec.13.2026.12.21.14.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:25:58 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Petr Machata <petrm@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	magomedov.murat@gmail.com
Subject: [RFC PATCH net-next 2/2] selftests: net: vxlan: test src_vni without external mode
Date: Mon, 21 Dec 2026 14:25:54 -0800
Message-ID: <20261221222554.1077961-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
References: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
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

Add an FDB entry with src_vni 3000 on a VXLAN device with VNI 2000
and no "external" flag. Omit src_vni in the following commands.

Check that get finds the entry and a second add fails. Verify that
replace succeeds, changes the destination and leaves one entry for
the MAC. Check that delete removes the entry.

Without the previous patch, the first get fails.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 .../net/test_vxlan_fdb_changelink.sh          | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/testing/selftests/net/test_vxlan_fdb_changelink.sh b/tools/testing/selftests/net/test_vxlan_fdb_changelink.sh
index 8b414d0edada..9bfcb73106fb 100755
--- a/tools/testing/selftests/net/test_vxlan_fdb_changelink.sh
+++ b/tools/testing/selftests/net/test_vxlan_fdb_changelink.sh
@@ -4,6 +4,7 @@
 ALL_TESTS="
 	test_set_remote
 	test_change_mc_remote
+	test_src_vni
 "
 source lib.sh
 
@@ -107,6 +108,52 @@ test_change_mc_remote()
 	log_test "MC group report after changing VXLAN remote MC->UC"
 }
 
+# Without "external" the device has one VNI. An entry added with another
+# source VNI is still found, replaced and deleted without one.
+test_src_vni()
+{
+	local mac=02:00:00:00:0b:01
+	local dump n
+	local what="FDB entry added with a source VNI"
+
+	RET=0
+
+	if ! adf_ip_link_add vx up type vxlan id 2000 dstport 4789; then
+		check_err 1 "could not create vx"
+		log_test "$what"
+		return
+	fi
+
+	bridge fdb add $mac dev vx self dst 192.0.2.20 src_vni 3000
+	check_err $? "add with a source VNI failed"
+
+	bridge fdb get $mac dev vx self &> /dev/null
+	check_err $? "get did not find the entry"
+
+	bridge fdb add $mac dev vx self dst 192.0.2.30 &> /dev/null
+	check_fail $? "a second add of the same MAC was accepted"
+
+	bridge fdb replace $mac dev vx self dst 192.0.2.40
+	check_err $? "replace failed"
+	dump=$(bridge fdb show dev vx)
+	check_err $? "FDB dump after replace failed"
+	n=$(grep -c "^$mac " <<< "$dump")
+	((n == 1))
+	check_err $? "expected 1 entry after replace, got $n"
+	grep -Fq "$mac dst 192.0.2.40 " <<< "$dump"
+	check_err $? "replace did not change the remote"
+
+	bridge fdb del $mac dev vx self &> /dev/null
+	check_err $? "del did not find the entry"
+	dump=$(bridge fdb show dev vx)
+	check_err $? "FDB dump after del failed"
+	n=$(grep -c "^$mac " <<< "$dump")
+	((n == 0))
+	check_err $? "expected no entry after del, got $n"
+
+	log_test "$what"
+}
+
 trap defer_scopes_cleanup EXIT
 
 tests_run
-- 
2.56.0

