Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314840;
	b=OgzClW+pGln8iAuOM2yeIXgBmV+Cx74pWUKzDi6/PUIVePXbXEvQgmld/+gyh17Si7ej
	 6WYIe8Y5/YWPvcc7RPpKoE5LozS7xb2r+D3LZx7DHvgNsr6iLGP18ZUOY1GMTr953rcug
	 SJ+qItpqdEY93iamb6DnsdP2SncRftz9Ty3FHRmyMtuSXg8eSvkTkcBiEC5Jl4TyMYIbO
	 LN4tHVtog3L4jQFy0MlfTIv24DYVODTZC6LtqE9pWSG0iwq124KnjP5kcwXaCUY2+Ttzy
	 cVeUaeJCM28kIewxhbxc837A6WX/zlFPjGBy4wj2i0JcgLAbqQre1Oyk9EXctftiW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314840;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=fADrjd/Fpwi1c2kje6arXgvk0l4wMJY35c1C25xT0rE=;
	b=gOp+Su9AnKROjo9xjbe1J1Tczv/FPqZluBixeoDLPyivIugvdCIfLLO0l3AZ1eDu9EPS
	 DWH7lyZlNgeWYdqJZX+am+O9UBctf9UDlsAauAhvhSAdFlI6BnTDBDjhrN4xmKClquqjk
	 3i/iOuj6MN858ZliDd5VR+PmQSOMtggdiUt0NIOVDSgvaDr5/HFvwPgxTJbppqvYHAuod
	 bpfxz3lRSmaP3CWtVuh47izlMiSCb7sUC4Eltak57cEZgiUyTfX8tdDSpPvzkAcP8hcvY
	 LDxcyyk7te08Loxis2dczkLCtYJUfgSgUdbV8AfyNCyFWIrAAk1sgmx8EyDFbrpmTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iJNPsNpC;
	arc=none smtp.remote-ip=95.215.58.201
Received: from mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B58606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 06:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B58606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iJNPsNpC
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kGZij08Lvxztq7Z051Jf9Oo7UrFy6NyJwP7cQZBKPsc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797314837; v=1; x=1797919637;
 b=iJNPsNpCskfYdhiccx/ov9Z9uAZgkOVLqNxEEmozFOwP5jrIT2CWk9qXV2LChEhU4VbmLhz1
 ityadEQeDLi9PUpLCECNVUSgXsgpVc47nVyKp+X/18B/T5NQJqiXrmrT7mKJNMUyYmN6S/jWFNj
 /Y5YnpWGSv975Totyucf/yLc=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 3cb5adc56636e939;
	Tue, 15 Dec 2026 06:07:17 +0000
X-Mizu-Trace-ID: 3cb5adc56636e939
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Tue, 15 Dec 2026 14:06:39 +0800
Subject: [PATCH net-next 1/3] bonding: use curr_active_slave for ignore
 updelay if available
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
Message-Id: <20261215-bond_balance_rr-v1-1-9a19f8aedac3@kylinos.cn>
References: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
In-Reply-To: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Jonathan Toppins <jon.toppins+linux@gmail.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, 
 Jay Vosburgh <jay.vosburgh@canonical.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Based on bonding.rst, 13.1, when a bonding interface has no active links,
the driver will immediately reuse the first link that goes up, even if the
updelay parameter has been specified (the updelay is ignored in this case).

For modes like balance-rr, broadcast that doesn't build or relay on
usable_slaves, the checking in bond_miimon_inspect will be ignored and
ignore_updelay will always be false.

Fix this by using curr_active_slave for balance-rr and broadcast. The
modes that relay on usable_slaves keep the same.

Fixes: f8a65ab2f3ff ("bonding: fix link recovery in mode 2 when updelay is nonzero")
Fixes: 45fc134bcfad ("bonding: do not set usable_slaves for broadcast mode")
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 drivers/net/bonding/bond_main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index e6e7a58179d7..d313126c96af 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2707,7 +2707,9 @@ static int bond_miimon_inspect(struct bonding *bond)
 	struct list_head *iter;
 	struct slave *slave;
 
-	if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP) {
+	if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP ||
+	    BOND_MODE(bond) == BOND_MODE_ROUNDROBIN ||
+	    BOND_MODE(bond) == BOND_MODE_BROADCAST) {
 		ignore_updelay = !rcu_dereference(bond->curr_active_slave);
 	} else {
 		struct bond_up_slave *usable_slaves;

-- 
2.56.0

