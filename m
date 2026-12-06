Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552456;
	b=2/rkPFzquQdXhb4NgEB2mAuvxX9pUq9UY+n/UPPhLp1woneIpOaoXyqAC3hXBgLWcDV2
	 u+hfOOntmtNVzIfE9KUXbbQI5siJHUPUxzZbC+r/lKBvVh9fPfsAy9bgaPR6oR0hlOX2V
	 5xSRkHeQmE3Wp6OWWUOJBxMUGbZBOJoikT/bhVaEE7MEfhynTstNizRfNvijhr+ix48z0
	 ZD34zz62/FvAjOZK5CwlpBAVfj2WT2Lq0w2hcsye/jsMgOvB3bX12MhggvUw8/K5vh+Qn
	 FQYhR401LHtaqMabPLeg5VrhGKvuXPyZffyZd/3u+BusHln8281GNydqzSPUzPCT3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fSt+X0+pnjB9qee3vBXuh5/ZVEMBKrtnGsKGemhY6YI=;
	b=Oe2a5rq+C+6HcK/vbFyxcU2JMNu6J/aGBfj3xsY37kl5+SOCf+dVsMfU1mHJ1EJruUxY
	 Ejv6deeuFZSM6uFHzupbdvhptW3tK6zJZrZnPUFl0SLs8fvpobpt646Yr3e1Tpyhx+oSq
	 N96aqUhF9uG1Hq23O8AcWWE1ZDNVMyLgc+7Cde/re6W//xkdn7Mcjb8nE2N/iF321TOIO
	 ms+2UhDOGEYsXJ1Z6oKkDiWiYw/6DT1ceLlACqCVJfEP6pQvb9Se0nl0//+WBQ8V1fikr
	 mrKUJv+ZzpCAdMth5NF9/vHQN6fWt8BKYuCjPbVpNo7qGkzPmmH1HufXbW/nkfZS2zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEkKSY5s;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19EB606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 10:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D19EB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEkKSY5s
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so4182184eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 02:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552455; x=1797157255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fSt+X0+pnjB9qee3vBXuh5/ZVEMBKrtnGsKGemhY6YI=;
        b=YEkKSY5suAaM7VDtB1yIYKMDSCmN2uefChmbdh6jZYeRtnkHQxEylcvS6+gmE27wp2
         S9jxUWxo3gsejwqTMDX+lq2BpY6XR3W6qEIUW5Il29w7qX2CBFRxcLdfKm0LJvzRlpZw
         NhCWMn66uEQG1VEniA0JS/x7rqC2I/9ui+xLNqTJk+vXHMCqqq8kj+073A4PFt9KNTeE
         4pQZ5RmbAyfi8YIhiverv5mWkumeAiArV9iQzS04d5GCEdL1en/rr2tgz1miQ7H4t/yE
         3ssO5ZhjdRSPz68LviAMBBK0VNm6TST7rmre/G86SGQLVkApxxzNPCUwC/0b81PCjP7q
         9Ttg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552455; x=1797157255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSt+X0+pnjB9qee3vBXuh5/ZVEMBKrtnGsKGemhY6YI=;
        b=wsGLFo91nXdQObiP0keMpcvn0WWLDvTrNbJ7/AWHszMXs65pdSe5ep6IwVoZS6/NRB
         uslCwbYhqfYZ8R21/oa3oqJg8iDSjjofnzynt5n4e4rf4EVCvg9fDcXzP0Zu01D5G5nt
         7XpgplWY6qv06jldd5JQTSNXIABqzH2n32EOFWr0bZ4AQw+ifa+Qxg2ZeduQoZkbiq3J
         9M3pmqOAU2IGf6EMbMDAWggOT2WsJi0Wknph6z7vz840KihoaeajuFYJep3l/I5Ceoeo
         aLYa3MtJ/9ef0IrsedUghbLa6eKgqqs9HQiYyQRposgu3z/wwcxQ8TEfpgAUHOyIXyA1
         gV+w==
X-Forwarded-Encrypted: i=1; AL+hErHnzuf03j/gnaClcarItw7zk55+ANlEneDb1zHUs8JxhE/+SyJd5+RaSC9jhsJZPv8zUsPbKcHD8jN4f/renus=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzZDBsKN2pC/AAWsZ8J0b6IzXGrr/wB2kiNHoffw9XLJdKB+gI
	IC9u++fga9uYeX5mjxzn5kJHRMOMDSru0/ijYYTEizqbHmqVUqqU5S8=
X-Gm-Gg: AZFdTZcDfdEXxFfb8tLohA56bTtkPyCNFldUKdTCOYefezZMaXv/Zwi0dkzc3TH9Xu4
	hRb3CqSdHXXD8k+APXGLfH0A88iH3+rafnHXytMW3PxuoPjAMc1fyeQca+n9uPrzvyOcdr/YzOw
	33EpRmqvkAYLSrH6xrzQ2kSPfsVub2jUsy18KgqiaKjoIdb/hooaDPyRqNngDYT/LX7iTcHamZ8
	pXzUqaY6GkGyppieViGJKAjRm3xAhswEsJGPOnkaTjWX0/EVIrnBipEUGKYoqcMCPjU9OB6prP1
	tIZJeygAQpX3Vb4eDw/NBM82J8bYz20KNPqDB512siISNgev++sqkuOuu8vPfP+dKQeXO9qdYwe
	G6RzeFXuG3GtRvpGi7Z+bjWWACHSandsf0gTziDThKyan0KK1CpSWQ8aBeljsYslzx1HAqVaqdf
	yCu9f4DEbpyzbmBS8AeAjsgJGyWF5lgJLi82FlRUt6Tgj/pWT6Zyp849nKqb6U0TIKGgVK/QhRA
	pYPPE2ZivI/dH0CK2Cu++F30oMS5HkyCVNLbzD1/XCOodWJIAseCc+LTS5eshvbPl8isT3Y1miB
	GFu7zdDiL7Db18R/3TRE
X-Received: by 2002:a05:693c:63c4:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38752142073mr7034044eec.11.1796552454773;
        Sun, 06 Dec 2026 02:20:54 -0800 (PST)
Received: from kali ([39.52.248.243])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm33937507eec.21.2026.12.06.02.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:20:54 -0800 (PST)
From: Muhammad Umer <mumer.mobi@gmail.com>
To: jhs@mojatatu.com,
	jiri@resnulli.us
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 0/2] net/sched: reject binding actions with a goto chain of another block
Date: Sun,  6 Dec 2026 05:20:10 -0500
Message-ID: <20261206102012.2264-1-mumer.mobi@gmail.com>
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

A tc filter can bind an existing action by index. When that action
holds a goto chain of another block, classification continues in that
block and the qdisc owning the binding filter can receive class
pointers belonging to a different qdisc.

Patch 1 rejects such binds, patch 2 adds tc-testing cases for it.

Muhammad Umer (2):
  net/sched: act_api: reject binding actions that jump to another block
  selftests/tc-testing: add gact goto chain cross-block bind tests

 net/sched/act_api.c                           | 28 ++++++++++
 .../actions/gact-goto-chain-block.json        | 54 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 tools/testing/selftests/tc-testing/tc-tests/actions/gact-goto-chain-block.json

-- 
2.53.0

