<script setup>
    import { useGlobalState } from '../stores/globalStore';    
    import ProgressBar from 'primevue/progressbar';
    import 'primeicons/primeicons.css';
    import locale from "../locale";

    const globalState = useGlobalState();

    const warehouseFeatures = [
        {
            icon: 'pi pi-box',
            title: locale('warehouse', 'features.stock_management.title', 'Stock Management'),
            description: locale('warehouse', 'features.stock_management.description', 'Monitor and track your inventory levels in real-time')
        },
        {
            icon: 'pi pi-chart-line',
            title: locale('warehouse', 'features.inventory_tracking.title', 'Inventory Tracking'),
            description: locale('warehouse', 'features.inventory_tracking.description', 'Track stock levels and get alerts for low inventory')
        },
        {
            icon: 'pi pi-refresh',
            title: locale('warehouse', 'features.stock_rotation.title', 'Stock Rotation'),
            description: locale('warehouse', 'features.stock_rotation.description', 'Efficiently manage stock rotation and inventory flow')
        }
    ];
</script>

<template>
    <div class="warehouse-container">
        <!-- Side Panel -->
        <div class="info-sidebar">
            <div class="card">
                <div class="banner-wrapper">
                    <img class="banner" src="/packagedelivery.png" alt="Package Delivery">
                </div>
                <h2 class="title">{{ locale('warehouse', 'stock_header') }}</h2>
                <div class="features-grid">
                    <div v-for="feature in warehouseFeatures" 
                         :key="feature.title" 
                         class="feature-item">
                        <div class="feature-icon">
                            <i :class="feature.icon"></i>
                        </div>
                        <div class="feature-content">
                            <h3>{{ feature.title }}</h3>
                            <p>{{ feature.description }}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <div class="stock-grid">
                <div v-for="(stock, index) in globalState.pageData.value.stock" 
                     :key="index"
                     class="stock-item">
                    <div class="stock-icon">
                        <i class="pi pi-box"></i>
                    </div>
                    <div class="stock-info">
                        <div class="stock-header">
                            <h3>{{ stock.label }}</h3>
                            <span class="stock-count">{{ stock.amount }}/{{ stock.limit }}</span>
                        </div>
                        <ProgressBar :value="Math.ceil((stock.amount / stock.limit) * 100)" 
                                   :class="{'low-stock': (stock.amount / stock.limit) < 0.3,
                                           'medium-stock': (stock.amount / stock.limit) >= 0.3 && (stock.amount / stock.limit) < 0.7,
                                           'high-stock': (stock.amount / stock.limit) >= 0.7}" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<style scoped lang="scss">
.warehouse-container {
    display: flex;
    gap: 2vh;
    padding: 2vh;
    height: 100%;
    width: 100%;
    color: white;
    min-height: 52vh;
    max-height: 52vh;
    min-width: 90vh;
    max-width: 90vh;    .info-sidebar {
        width: 30vh;
        min-width: 30vh;

        .card {
            background-color: rgb(32, 32, 32);
            border-radius: 0.8vh;
            padding: 2vh;
            height: 100%;
            display: flex;
            flex-direction: column;
            gap: 2vh;            .banner-wrapper {
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 1vh;

                .banner {
                    width: 12vh;
                    height: auto;
                }
            }

            .title {
                font-size: 1.8vh;
                font-weight: 600;
                margin: 0;
                text-align: center;
            }

            .features-grid {
                display: flex;
                flex-direction: column;
                gap: 1vh;
                padding: 0.5vh;                    .feature-item {
                    display: flex;
                    gap: 1vh;
                    padding: 1vh;
                    background: rgba(255, 255, 255, 0.05);
                    border-radius: 0.8vh;
                    transition: all 0.2s ease;

                    &:hover {
                        background: rgba(255, 255, 255, 0.08);
                    }

                    .feature-icon {
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        width: 3.5vh;
                        height: 3.5vh;
                        min-width: 3.5vh;
                        background: rgba(87, 182, 87, 0.1);
                        border-radius: 0.6vh;

                        i {
                            font-size: 1.6vh;
                            color: rgb(87, 182, 87);
                        }
                    }

                    .feature-content {
                        display: flex;
                        flex-direction: column;
                        gap: 0.3vh;

                        h3 {
                            font-size: 1.4vh;
                            font-weight: 600;
                            margin: 0;
                            color: white;
                        }

                        p {
                            font-size: 1.2vh;
                            color: rgb(200, 200, 200);
                            margin: 0;
                            line-height: 1.4vh;
                        }
                    }
                }
            }
        }
    }

    .main-content {
        flex: 1;
        background: rgb(32, 32, 32);
        border-radius: 0.8vh;
        padding: 2vh;
        overflow-y: auto;

        .stock-grid {
            display: flex;
            flex-direction: column;
            gap: 1.5vh;

            .stock-item {
                display: flex;
                gap: 2vh;
                padding: 2vh;
                background: rgba(255, 255, 255, 0.05);
                border-radius: 0.8vh;
                transition: all 0.2s ease;

                &:hover {
                    background: rgba(255, 255, 255, 0.08);
                }

                .stock-icon {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 5vh;
                    height: 5vh;
                    background: rgba(87, 182, 87, 0.1);
                    border-radius: 0.6vh;

                    i {
                        font-size: 2vh;
                        color: rgb(87, 182, 87);
                    }
                }

                .stock-info {
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                    gap: 1.5vh;

                    .stock-header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;

                        h3 {
                            font-size: 1.6vh;
                            font-weight: 600;
                            margin: 0;
                        }

                        .stock-count {
                            font-size: 1.4vh;
                            color: rgb(200, 200, 200);
                        }
                    }

                    :deep(.p-progressbar) {
                        height: 1.2vh;
                        border-radius: 0.6vh;
                        background: rgba(255, 255, 255, 0.1);
                        overflow: hidden;

                        .p-progressbar-value {
                            transition: width 0.3s ease;
                        }

                        &.low-stock .p-progressbar-value {
                            background: rgb(239, 68, 68);
                        }

                        &.medium-stock .p-progressbar-value {
                            background: rgb(234, 179, 8);
                        }

                        &.high-stock .p-progressbar-value {
                            background: rgb(87, 182, 87);
                        }
                    }
                }
            }
        }

        &::-webkit-scrollbar {
            width: 0.4vh;
        }

        &::-webkit-scrollbar-track {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 1vh;
        }

        &::-webkit-scrollbar-thumb {
            background: rgba(87, 182, 87, 0.3);
            border-radius: 1vh;

            &:hover {
                background: rgba(87, 182, 87, 0.5);
            }
        }
    }
}
</style>