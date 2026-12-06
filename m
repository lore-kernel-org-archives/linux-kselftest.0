Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571819;
	b=G5EfkR8XQLIY6cejRZUC9ps/7jWMfeQ04sMX+kNmoKE7BB+JBwEXPtkgQ7VQEn06eh79
	 qk3pW1ya469I8Mk3kg0sQrQg5F00s0zAiMBnxU4yrQ3WHRcOVOx6t9YqJlD2ehZJDxRvL
	 6//sOAcVSUSl4eQsprPd/2bHvWXvuOJ2Vjww9ewmKVwAEjQLE2E0fJazxOJwy14o00oA/
	 HBDgScZ9fAr6TRRfj4EKD/UfnHrQegXXZfDq0pXphmlBq6XHwpGYYr79T2vA1b0pOI2Uo
	 H2o+xZcIGIRXJqpzRz+0f2ziZ7sDtOvUtuS1mNayHYS4O+QhctaREaxy4LjeWbNMimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
	b=DfCXc6AMXurr+VBYZ+zikQ5l2rOxPq4zA5LtR7+urk7ub8wqz0YZqBbeR3hwW+Tyvt69
	 jVpavMLax/PGJvEf0QURcThlR/OCVBJrZcn4NA87Q/jzgbZfVTD9IwIK3fN5tKuYxN+Jq
	 nVWCiM4mk/IAmA9MYK/XpiajcyVLulSg3dXiWuKV0m8aN66JolFMK++JJhEh8b2ZyQGJD
	 /YBvpnOzn/OUh/uYW5IvU6XJYBinNXwcM8AhLhP74VWYZBcl9PcgUtdpOWXIbXKoUdl+C
	 ke7uTg5DLtw2e20+3Y370JePA0nMvmEftmW9hCRVQF3vTxBXDZI0kwssUYJ48oLETUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Q6gzEyCf;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B647606A31F
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 15:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B647606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Q6gzEyCf
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1646530a91.3
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 07:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796571818; x=1797176618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
        b=Q6gzEyCfqqVj9+zqmY2NzeGY7M2mP+r69kbKbP31atHzKo4i2oL0aaY48lCBjaKJ9D
         eEIykRMEfCHx5T20SbK44EMCYJrhkIHNAl9Y2OaEQA+a8mmHockqbmBqQbDKDBptvjw8
         hojTvvm/0f+US+ZzK7e9oVajEjvTupNErBvzuGWA2aHGKqrhddegqEaM/6tuIsmvNmR4
         4bmdpMB4mElXqA2ntyxC/nJyatXkhoFAiI2K6q+uoNQ5gD7zAjKVNZIyB6hgo/jG4imf
         nLJlluZZPYo8uXRP2BhdjJGovq77y6nf5bDyro+vLrJqR6GMhZQtoKZLFt2hXpFNT/NJ
         6png==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571818; x=1797176618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jp+zDCUBgrxRzOVnzN0SLQYI68pEW0JFfkekHBZF/Ak=;
        b=rOsmG35VZPTQ6rF93AYzxLiTNv+Zi4oZU348cNV1WYc5x88wyU1/9hmXYd2QrHye/8
         TckWoKWOUVW4rU192zrgsQeMnvYYGklfHG8+d11CcTb7NpG6FGGU7Ci+E/CTHlX875am
         IJ6rOjR+rhPHbuojDXajKIq/2c4OkF1JOyFYaQvBX+eqFlT+6qiG1mk03knROK7sP1uR
         SJDB6wgPRINsBoso/h6H34iqcA9hwtK34++DRcFF2IanTzLLdXmiNNyFUJHNoL5eQfz/
         uZTMlbODzLRrzMkZV7PRNTI37jKJr7kVZubao7jKpQ1DBtmk8HZzDDNLKj99Uu4RGi6s
         BKqg==
X-Forwarded-Encrypted: i=1; AL+hErF1w8nX17u1VP2HELHpFQNCkRzX26w4kydJR3rhyyM2DKu4nr2ilsuArNvQb9eLsD3UWMAHW+r2iKVPecrPINY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWn34E7tU7+2x1Oj5DESAQZ+MTocWoxyGgKw9uf8aVCrPishGH
	n6KkU+HVNnuhZlqL5mtfEMQ16vEDbBgp/Gly9MGADh1GVwhuju0qGmdTGr5hS7j45WH/KNb+dHb
	OR33kZTr5iopfszFD+YCRZFAX6slyOqFzjX6e
X-Gm-Gg: AZFdTZe2VFmykd5iUQBCzdTg5Y+vMFvXkcMGOXvlNFzNSNOkbZTM17nH0A0SY44Vmhz
	ThLOMjzkvyF66uCjWwVYmJICq07bVWZnnwYL5mkCXbDduPZVNBEtJHs+5YZBA55SiDowiEwS2Yg
	XpaME33Nfk4VhX/OBtaHT/D9uJ5FNVZzH3Wp3Ro0nA4gmefNerXacqp4/czjeMrQSrQLCHIk2e4
	mLZgVGsL/UeI9tUxzEVwOirxFuvLt4UKaNKN67w8UpEzQtWqBLjAkdz72iSAqzRiX2WZrXo4Eoy
	IOoSZ6nCmbyPFQ2R9RW3T3v0pbviX6VojuKYeOeIYVqJ766S7UlVqL4EWYSl42Wtoqb26kEDZVS
	PbML1sknbWDtBWSMmxcu5YY9Fzf2yCwyfeBjTQKY=
X-Received: by 2002:a17:90b:4b86:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b5e06392f9mr6622780a91.36.1796571817634;
        Sun, 06 Dec 2026 07:43:37 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b6166d6b8asm1607377a91.2.2026.12.06.07.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:43:37 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id D9B2934067E;
	Sun,  6 Dec 2026 07:43:35 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH net] selftests: fib_nexthops: Reset rc before the no valid neighbor tests
Date: Sun,  6 Dec 2026 15:43:25 +0000
Message-ID: <20261206154325.791727-1-tmenninger@everpuredata.com>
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

The "Multipath selection with no valid neighbor" tests in
ipv4_mpath_select() and ipv6_mpath_select() don't set rc themselves,
so they report the result of the test before them. Reset rc first.

Fixes: c7e95bbda822 ("selftests: net: Add test cases for nexthop groups with invalid neighbors")
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
 tools/testing/selftests/net/fib_nexthops.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
index adbec51917eb..264ac202d188 100755
--- a/tools/testing/selftests/net/fib_nexthops.sh
+++ b/tools/testing/selftests/net/fib_nexthops.sh
@@ -814,6 +814,7 @@ ipv4_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	rc=0
 	run_cmd "$IP neigh add 172.16.1.2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 172.16.2.2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 172.16.101.1"
@@ -867,6 +868,7 @@ ipv6_mpath_select()
 	done
 	log_test $rc 0 "Use valid neighbor during multipath selection"
 
+	rc=0
 	run_cmd "$IP neigh add 2001:db8:91::2 dev veth1 nud incomplete"
 	run_cmd "$IP neigh add 2001:db8:92::2 dev veth3 nud incomplete"
 	run_cmd "$IP route get 2001:db8:101::1"
-- 
2.53.0

